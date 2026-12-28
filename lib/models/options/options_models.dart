enum OptionType {
  ce('CE'),
  pe('PE');

  const OptionType(this.code);
  final String code;

  static OptionType? fromCode(String? raw) {
    if (raw == null) return null;
    final upper = raw.trim().toUpperCase();
    if (upper == 'CE' || upper == 'CALL' || upper == 'C') return OptionType.ce;
    if (upper == 'PE' || upper == 'PUT' || upper == 'P') return OptionType.pe;
    return null;
  }
}

class GreeksModel {
  const GreeksModel({
    this.delta,
    this.gamma,
    this.theta,
    this.vega,
    this.rho,
  });

  final double? delta;
  final double? gamma;
  final double? theta;
  final double? vega;
  final double? rho;
}

class OptionsContractModel {
  const OptionsContractModel({
    required this.strike,
    required this.optionType,
    this.lastPrice,
    this.openInterest,
    this.changeInOi,
    this.volume,
    this.impliedVolatility,
    this.bid,
    this.ask,
    this.bidQty,
    this.askQty,
    this.greeks,
  });

  final double strike;
  final OptionType optionType;
  final double? lastPrice;
  final double? openInterest;
  final double? changeInOi;
  final double? volume;
  final double? impliedVolatility;
  final double? bid;
  final double? ask;
  final double? bidQty;
  final double? askQty;
  final GreeksModel? greeks;

  double? get bidAskSpread =>
      (bid != null && ask != null && ask! >= bid!) ? ask! - bid! : null;

  double? get midPrice =>
      (bid != null && ask != null && ask! >= bid!) ? (bid! + ask!) / 2.0 : null;

  double? get spreadPct {
    final spread = bidAskSpread;
    final mid = midPrice;
    if (spread == null || mid == null || mid <= 0) return null;
    return (spread / mid) * 100.0;
  }
}

class OptionsSnapshotModel {
  const OptionsSnapshotModel({
    this.id,
    required this.underlyingSymbol,
    required this.exchangeCode,
    required this.expiryUtc,
    required this.timestampUtc,
    required this.sourceTimezone,
    this.underlyingSpot,
    this.riskFreeRate,
    this.dividendYield,
    required this.contracts,
  });

  final int? id;
  final String underlyingSymbol;
  final String exchangeCode;
  final DateTime expiryUtc;
  final DateTime timestampUtc;
  final String sourceTimezone;
  final double? underlyingSpot;
  final double? riskFreeRate;
  final double? dividendYield;
  final List<OptionsContractModel> contracts;
}
