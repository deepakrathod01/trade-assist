import '../../models/events/event_models.dart';
import '../../models/market/market_models.dart';
import '../../models/options/options_models.dart';
import 'provider_errors.dart';

class ProviderMetadata {
  const ProviderMetadata({
    required this.id,
    required this.displayName,
    required this.requiresPaidSubscription,
    required this.supportsHistorical,
    required this.supportsOptionsChain,
    required this.supportsLiveQuotes,
    required this.supportsWebSocketStreaming,
    required this.rateLimitSummary,
  });

  final String id;
  final String displayName;
  final bool requiresPaidSubscription;
  final bool supportsHistorical;
  final bool supportsOptionsChain;
  final bool supportsLiveQuotes;
  final bool supportsWebSocketStreaming;
  final String rateLimitSummary;
}

class LiveQuote {
  const LiveQuote({
    required this.symbol,
    required this.exchangeCode,
    required this.providerId,
    required this.sourceTimestampUtc,
    required this.fetchedAtUtc,
    required this.lastPrice,
    this.open,
    this.high,
    this.low,
    this.previousClose,
    this.volume,
    this.openInterest,
    this.bid,
    this.ask,
    this.bidQty,
    this.askQty,
    this.isStreaming = false,
  });

  final String symbol;
  final String exchangeCode;
  final String providerId;
  final DateTime sourceTimestampUtc;
  final DateTime fetchedAtUtc;
  final double lastPrice;
  final double? open;
  final double? high;
  final double? low;
  final double? previousClose;
  final double? volume;
  final double? openInterest;
  final double? bid;
  final double? ask;
  final double? bidQty;
  final double? askQty;
  final bool isStreaming;
}

class NewsHeadline {
  const NewsHeadline({
    required this.headline,
    required this.source,
    required this.publicationTimestampUtc,
    required this.url,
    required this.category,
    required this.relatedInstruments,
    required this.importedAtUtc,
    required this.providerId,
  });

  final String headline;
  final String source;
  final DateTime publicationTimestampUtc;
  final String url;
  final String category;
  final List<String> relatedInstruments;
  final DateTime importedAtUtc;
  final String providerId;
}

class CorporateAnnouncement {
  const CorporateAnnouncement({
    required this.title,
    required this.symbol,
    required this.exchangeCode,
    required this.source,
    required this.publicationTimestampUtc,
    required this.url,
    required this.category,
    required this.importedAtUtc,
    required this.providerId,
  });

  final String title;
  final String symbol;
  final String exchangeCode;
  final String source;
  final DateTime publicationTimestampUtc;
  final String url;
  final String category;
  final DateTime importedAtUtc;
  final String providerId;
}

abstract interface class BrokerAuthenticationProvider {
  ProviderMetadata get metadata;
  Future<ProviderAuthState> getAuthState();
  Future<void> validateAndActivateSession();
  Future<void> renewSessionIfSupported();
  Future<void> clearSession();
}

abstract interface class MarketDataProvider {
  ProviderMetadata get metadata;
  Future<LiveQuote> fetchQuote({
    required String symbol,
    required String exchangeCode,
  });

  /// Returns a live WebSocket stream only if officially supported by the provider.
  Stream<LiveQuote>? connectLiveStream({
    required List<({String symbol, String exchangeCode})> instruments,
  });

  Future<void> disconnectLiveStream();
}

abstract interface class HistoricalDataProvider {
  ProviderMetadata get metadata;
  Future<List<CandleModel>> fetchHistoricalCandles({
    required int instrumentId,
    required String symbol,
    required String exchangeCode,
    required InstrumentType instrumentType,
    required Timeframe timeframe,
    required DateTime fromUtc,
    required DateTime toUtc,
  });
}

abstract interface class OptionsChainProvider {
  ProviderMetadata get metadata;
  Future<OptionsSnapshotModel> fetchOptionsChain({
    required String underlyingSymbol,
    required String exchangeCode,
    required DateTime expiryUtc,
  });
}

abstract interface class NewsDataProvider {
  String get providerId;
  Future<List<NewsHeadline>> fetchHeadlines({String? filterSymbol});
}

abstract interface class EconomicDataProvider {
  String get providerId;
  Future<List<MarketEventModel>> fetchEconomicEvents({
    required DateTime fromUtc,
    required DateTime toUtc,
  });
}

abstract interface class CorporateAnnouncementsProvider {
  String get providerId;
  Future<List<CorporateAnnouncement>> fetchAnnouncements({
    required String symbol,
    required String exchangeCode,
  });
}
