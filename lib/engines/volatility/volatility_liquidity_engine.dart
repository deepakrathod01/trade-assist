import '../../models/market/market_models.dart';
import '../../models/options/options_models.dart';
import '../indicators/technical_indicators.dart';

enum VolatilityRegime { low, normal, high, unknown }

class VolatilityLiquidityResult {
  const VolatilityLiquidityResult({
    required this.regime,
    this.latestAtr,
    this.historicalVolatilityPct,
    this.atrPercentile,
    required this.isExpanding,
    required this.hasGapRisk,
    this.bidAskSpreadPct,
    this.estimatedSlippagePct,
    required this.isIlliquid,
    required this.warnings,
  });

  final VolatilityRegime regime;
  final double? latestAtr;
  final double? historicalVolatilityPct;
  final double? atrPercentile;
  final bool isExpanding;
  final bool hasGapRisk;
  final double? bidAskSpreadPct;
  final double? estimatedSlippagePct;
  final bool isIlliquid;
  final List<String> warnings;
}

class VolatilityLiquidityEngine {
  const VolatilityLiquidityEngine._();

  static VolatilityLiquidityResult analyze({
    required List<CandleModel> candles,
    OptionsContractModel? optionalContract,
    double maxAcceptableSpreadPct = 1.5,
  }) {
    final warnings = <String>[];
    if (candles.length < 21) {
      return const VolatilityLiquidityResult(
        regime: VolatilityRegime.unknown,
        isExpanding: false,
        hasGapRisk: false,
        isIlliquid: true,
        warnings: ['Insufficient candle history (<21 bars) for volatility regime.'],
      );
    }

    final atrSeries = TechnicalIndicators.atr(candles, period: 14);
    final validAtr = atrSeries.whereType<double>().toList();
    final latestAtr = validAtr.isNotEmpty ? validAtr.last : null;

    final closes = candles.map((c) => c.close).toList();
    final hv = TechnicalIndicators.historicalVolatility(closes, period: 20).last;

    double? atrPct;
    var regime = VolatilityRegime.unknown;
    var isExpanding = false;

    if (latestAtr != null && validAtr.length >= 5) {
      final belowCount = validAtr.where((v) => v <= latestAtr).length;
      atrPct = (belowCount / validAtr.length) * 100.0;
      regime = atrPct >= 75
          ? VolatilityRegime.high
          : (atrPct <= 25 ? VolatilityRegime.low : VolatilityRegime.normal);

      final prevAtr = validAtr[validAtr.length - 4];
      isExpanding = latestAtr > prevAtr * 1.15;
    }

    final latest = candles.last;
    final prev = candles[candles.length - 2];
    final gap = (latest.open - prev.close).abs();
    final hasGapRisk = latestAtr != null && latestAtr > 0 && gap > latestAtr * 1.5;
    if (hasGapRisk) {
      warnings.add('Recent overnight/session gap exceeded 1.5x ATR.');
    }

    double? spreadPct;
    double? slippagePct;
    var isIlliquid = false;

    if (optionalContract != null) {
      spreadPct = optionalContract.spreadPct;
      if (spreadPct == null) {
        isIlliquid = true;
        warnings.add('Missing bid/ask quotes for liquidity assessment.');
      } else {
        slippagePct = spreadPct * 0.5;
        if (spreadPct > maxAcceptableSpreadPct) {
          isIlliquid = true;
          warnings.add(
            'Wide bid-ask spread (${spreadPct.toStringAsFixed(2)}% > ${maxAcceptableSpreadPct.toStringAsFixed(2)}%).',
          );
        }
      }
      if ((optionalContract.volume ?? 0) <= 0) {
        isIlliquid = true;
        warnings.add('Zero or missing contract volume.');
      }
    } else {
      // Cash/Futures proxy liquidity check via zero-volume bars
      final zeroVolBars =
          candles.sublist(candles.length - 10).where((c) => c.volume <= 0).length;
      if (zeroVolBars >= 3) {
        isIlliquid = true;
        warnings.add('Multiple recent zero-volume bars detected.');
      }
    }

    return VolatilityLiquidityResult(
      regime: regime,
      latestAtr: latestAtr,
      historicalVolatilityPct: hv,
      atrPercentile: atrPct,
      isExpanding: isExpanding,
      hasGapRisk: hasGapRisk,
      bidAskSpreadPct: spreadPct,
      estimatedSlippagePct: slippagePct,
      isIlliquid: isIlliquid,
      warnings: warnings,
    );
  }
}
