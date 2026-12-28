/// Supported chart and analysis timeframes.
enum Timeframe {
  m1('1m', Duration(minutes: 1)),
  m3('3m', Duration(minutes: 3)),
  m5('5m', Duration(minutes: 5)),
  m15('15m', Duration(minutes: 15)),
  m30('30m', Duration(minutes: 30)),
  h1('1h', Duration(hours: 1)),
  d1('1d', Duration(days: 1)),
  w1('1w', Duration(days: 7));

  const Timeframe(this.code, this.duration);

  final String code;
  final Duration duration;

  static Timeframe? fromCode(String raw) {
    final normalized = raw.trim().toLowerCase();
    for (final tf in values) {
      if (tf.code == normalized) return tf;
    }
    return null;
  }
}

enum InstrumentType {
  indexAsset('INDEX'),
  equity('EQUITY'),
  futures('FUTURES'),
  option('OPTION');

  const InstrumentType(this.code);
  final String code;

  static InstrumentType fromCode(String raw) {
    final upper = raw.trim().toUpperCase();
    for (final t in values) {
      if (t.code == upper) return t;
    }
    return InstrumentType.equity;
  }
}

class InstrumentModel {
  const InstrumentModel({
    this.id,
    required this.symbol,
    required this.exchangeCode,
    required this.instrumentType,
    this.underlyingSymbol,
    this.lotSize,
    this.tickSize,
    this.expiryUtc,
    this.strike,
    this.optionType,
    this.isWatchlisted = false,
  });

  final int? id;
  final String symbol;
  final String exchangeCode;
  final InstrumentType instrumentType;
  final String? underlyingSymbol;
  final int? lotSize;
  final double? tickSize;
  final DateTime? expiryUtc;
  final double? strike;
  final String? optionType;
  final bool isWatchlisted;
}

class CandleModel {
  const CandleModel({
    required this.instrumentId,
    required this.timeframe,
    required this.timestampUtc,
    required this.sourceTimezone,
    required this.open,
    required this.high,
    required this.low,
    required this.close,
    required this.volume,
    this.openInterest,
  });

  final int instrumentId;
  final Timeframe timeframe;
  final DateTime timestampUtc;
  final String sourceTimezone;
  final double open;
  final double high;
  final double low;
  final double close;
  final double volume;
  final double? openInterest;

  double get range => high - low;
  double get body => (close - open).abs();
  bool get isBullish => close >= open;
}
