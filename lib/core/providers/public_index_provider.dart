import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:http/http.dart' as http;

import '../../app/configuration/app_config.dart';
import '../../models/market/market_models.dart';
import '../database/app_database.dart';
import 'news/rss_news_provider.dart';
import 'provider_errors.dart';

class IndexDefinition {
  const IndexDefinition({
    required this.symbol,
    required this.displayName,
    required this.yahooTicker,
    required this.strikeStep,
  });

  final String symbol;
  final String displayName;
  final String yahooTicker;
  final int strikeStep;
}

const List<IndexDefinition> kIndianIndices = [
  IndexDefinition(
    symbol: 'NIFTY',
    displayName: 'NIFTY 50',
    yahooTicker: '^NSEI',
    strikeStep: 50,
  ),
  IndexDefinition(
    symbol: 'BANKNIFTY',
    displayName: 'BANK NIFTY',
    yahooTicker: '^NSEBANK',
    strikeStep: 100,
  ),
  IndexDefinition(
    symbol: 'FINNIFTY',
    displayName: 'FIN NIFTY',
    yahooTicker: 'NIFTY_FIN_SERVICE.NS',
    strikeStep: 50,
  ),
];

/// Fetches Indian index OHLCV candles and market news directly over HTTPS
/// with zero broker login, zero API keys, and local SQLite caching.
class PublicIndexProvider {
  PublicIndexProvider(this._db, {http.Client? httpClient})
      : _client = httpClient ?? http.Client();

  final AppDatabase _db;
  final http.Client _client;

  static String _mapInterval(Timeframe tf) => switch (tf) {
        Timeframe.m1 => '1m',
        Timeframe.m3 || Timeframe.m5 => '5m',
        Timeframe.m15 => '15m',
        Timeframe.m30 => '30m',
        Timeframe.h1 => '60m',
        Timeframe.d1 => '1d',
        Timeframe.w1 => '1wk',
      };

  static String _mapRange(Timeframe tf) => switch (tf) {
        Timeframe.m1 => '1d',
        Timeframe.m3 || Timeframe.m5 => '5d',
        Timeframe.m15 || Timeframe.m30 => '1mo',
        Timeframe.h1 => '3mo',
        Timeframe.d1 => '1y',
        Timeframe.w1 => '2y',
      };

  /// Fetches and caches candles for a single Indian index + timeframe.
  Future<int> syncIndex({
    required IndexDefinition index,
    required Timeframe timeframe,
  }) async {
    final encodedTicker = Uri.encodeComponent(index.yahooTicker);
    final interval = _mapInterval(timeframe);
    final range = _mapRange(timeframe);
    final url =
        'https://query1.finance.yahoo.com/v8/finance/chart/$encodedTicker?interval=$interval&range=$range';

    final resp = await _client.get(
      Uri.parse(url),
      headers: const {
        'User-Agent': 'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36',
        'Accept': 'application/json',
      },
    );

    if (resp.statusCode < 200 || resp.statusCode >= 300) {
      throw ProviderNetworkException(
        'Failed to fetch ${index.symbol} (HTTP ${resp.statusCode})',
        statusCode: resp.statusCode,
      );
    }

    final decoded = jsonDecode(resp.body);
    final resultList = decoded['chart']?['result'];
    if (resultList is! List || resultList.isEmpty) {
      throw ProviderNetworkException('No chart data returned for ${index.symbol}.');
    }

    final result = resultList.first as Map<String, dynamic>;
    final timestamps = result['timestamp'] as List?;
    final quoteList = result['indicators']?['quote'] as List?;
    if (timestamps == null || quoteList == null || quoteList.isEmpty) {
      return 0;
    }

    final quote = quoteList.first as Map<String, dynamic>;
    final opens = quote['open'] as List? ?? const [];
    final highs = quote['high'] as List? ?? const [];
    final lows = quote['low'] as List? ?? const [];
    final closes = quote['close'] as List? ?? const [];
    final volumes = quote['volume'] as List? ?? const [];

    final instId = await _db.getOrCreateInstrument(
      symbol: index.symbol,
      exchangeCode: 'NSE',
      instrumentType: InstrumentType.indexAsset.code,
    );

    final existingRows = await (_db.selectOnly(_db.historicalCandles)
          ..addColumns([_db.historicalCandles.sourceTimestampUtc])
          ..where(_db.historicalCandles.instrumentId.equals(instId) &
              _db.historicalCandles.timeframe.equals(timeframe.code)))
        .get();
    final existingTs = existingRows
        .map((r) => r.read(_db.historicalCandles.sourceTimestampUtc)!)
        .toSet();

    final nowMs = DateTime.now().toUtc().millisecondsSinceEpoch;
    var inserted = 0;

    await _db.transaction(() async {
      for (var i = 0; i < timestamps.length; i++) {
        final tsSec = (timestamps[i] as num?)?.toInt();
        final o = (i < opens.length ? opens[i] as num? : null)?.toDouble();
        final h = (i < highs.length ? highs[i] as num? : null)?.toDouble();
        final l = (i < lows.length ? lows[i] as num? : null)?.toDouble();
        final c = (i < closes.length ? closes[i] as num? : null)?.toDouble();
        final v =
            ((i < volumes.length ? volumes[i] as num? : null)?.toDouble()) ?? 0.0;

        if (tsSec == null || o == null || h == null || l == null || c == null) {
          continue;
        }
        if (o <= 0 || h <= 0 || l <= 0 || c <= 0 || h < l) continue;

        final tsMs = tsSec * 1000;
        if (!existingTs.add(tsMs)) continue;

        await _db.into(_db.historicalCandles).insert(
              HistoricalCandlesCompanion.insert(
                instrumentId: instId,
                timeframe: timeframe.code,
                sourceTimestampUtc: tsMs,
                sourceTimezone: AppConfig.defaultTimezone,
                importedAtUtc: nowMs,
                providerId: const Value('public_yahoo_v8'),
                open: o,
                high: h,
                low: l,
                close: c,
                volume: v < 0 ? 0.0 : v,
              ),
            );
        inserted++;
      }
    });

    return inserted;
  }

  /// Fetches Indian market news from public Google News RSS (zero API key).
  Future<int> syncMarketNews() async {
    final rss = RssNewsProvider(
      feedUrl:
          'https://news.google.com/rss/search?q=NIFTY+OR+BANKNIFTY+India+stock+market&hl=en-IN&gl=IN&ceid=IN:en',
      sourceName: 'Indian Market News',
      defaultCategory: 'MARKET_NEWS',
      httpClient: _client,
    );
    final items = await rss.fetchHeadlines();
    final existingUrls = (await (_db.selectOnly(_db.newsHeadlines)
              ..addColumns([_db.newsHeadlines.url]))
            .get())
        .map((r) => r.read(_db.newsHeadlines.url)!)
        .toSet();

    var inserted = 0;
    await _db.transaction(() async {
      for (final item in items.take(25)) {
        if (!existingUrls.add(item.url)) continue;
        await _db.into(_db.newsHeadlines).insert(
              NewsHeadlinesCompanion.insert(
                headline: item.headline,
                source: item.source,
                publicationTimestampUtc:
                    item.publicationTimestampUtc.millisecondsSinceEpoch,
                url: item.url,
                category: item.category,
                relatedInstruments: 'NIFTY,BANKNIFTY,FINNIFTY',
                importedAtUtc: item.importedAtUtc.millisecondsSinceEpoch,
                providerId: item.providerId,
              ),
            );
        inserted++;
      }
    });
    return inserted;
  }
}
