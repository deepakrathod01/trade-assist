import '../../engines/candles/candle_aggregator.dart';
import '../../models/market/market_models.dart';
import '../database/app_database.dart';

class MarketDataRepository {
  MarketDataRepository(this._db);

  final AppDatabase _db;

  Future<List<InstrumentModel>> getAllInstruments() async {
    final rows = await _db.select(_db.instruments).get();
    return rows
        .map(
          (r) => InstrumentModel(
            id: r.id,
            symbol: r.symbol,
            exchangeCode: r.exchangeCode,
            instrumentType: InstrumentType.fromCode(r.instrumentType),
            underlyingSymbol: r.underlyingSymbol,
            lotSize: r.lotSize,
            tickSize: r.tickSize,
            expiryUtc: r.expiryUtc != null
                ? DateTime.fromMillisecondsSinceEpoch(r.expiryUtc!, isUtc: true)
                : null,
            strike: r.strike,
            optionType: r.optionType,
            isWatchlisted: r.isWatchlisted,
          ),
        )
        .toList();
  }

  /// Loads candles for [timeframe], or aggregates from a finer stored timeframe
  /// if exact [timeframe] rows are absent.
  Future<List<CandleModel>> loadCandles({
    required int instrumentId,
    required Timeframe timeframe,
    int? startUtcMs,
    int? endUtcMs,
  }) async {
    final direct = await _db.getCandles(
      instrumentId: instrumentId,
      timeframe: timeframe.code,
      startUtc: startUtcMs,
      endUtc: endUtcMs,
    );

    if (direct.isNotEmpty) {
      return direct.map(_toModel).toList();
    }

    // Try aggregating from finer timeframes
    for (final candidate in Timeframe.values) {
      if (candidate.duration >= timeframe.duration) continue;
      final finer = await _db.getCandles(
        instrumentId: instrumentId,
        timeframe: candidate.code,
        startUtc: startUtcMs,
        endUtc: endUtcMs,
      );
      if (finer.isNotEmpty) {
        return CandleAggregator.aggregate(
          sourceCandles: finer.map(_toModel).toList(),
          targetTimeframe: timeframe,
        );
      }
    }

    return const [];
  }

  CandleModel _toModel(HistoricalCandle c) {
    return CandleModel(
      instrumentId: c.instrumentId,
      timeframe: Timeframe.fromCode(c.timeframe) ?? Timeframe.d1,
      timestampUtc:
          DateTime.fromMillisecondsSinceEpoch(c.sourceTimestampUtc, isUtc: true),
      sourceTimezone: c.sourceTimezone,
      open: c.open,
      high: c.high,
      low: c.low,
      close: c.close,
      volume: c.volume,
      openInterest: c.openInterest,
    );
  }
}
