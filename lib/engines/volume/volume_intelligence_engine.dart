import '../../models/market/market_models.dart';
import '../indicators/technical_indicators.dart';

class VolumeAnalysisResult {
  const VolumeAnalysisResult({
    this.latestVolume,
    this.latestRelativeVolume,
    required this.isAbnormalVolume,
    this.volumeAccelerationPct,
    required this.hasBearishPriceVolumeDivergence,
    required this.hasBullishPriceVolumeDivergence,
    required this.isVolumeBreakout,
    required this.observations,
  });

  final double? latestVolume;
  final double? latestRelativeVolume;
  final bool isAbnormalVolume;
  final double? volumeAccelerationPct;
  final bool hasBearishPriceVolumeDivergence;
  final bool hasBullishPriceVolumeDivergence;
  final bool isVolumeBreakout;
  final List<String> observations;
}

class VolumeIntelligenceEngine {
  const VolumeIntelligenceEngine._();

  static VolumeAnalysisResult analyze(List<CandleModel> candles) {
    if (candles.length < 21) {
      return const VolumeAnalysisResult(
        isAbnormalVolume: false,
        hasBearishPriceVolumeDivergence: false,
        hasBullishPriceVolumeDivergence: false,
        isVolumeBreakout: false,
        observations: ['Insufficient bars (<21) for 20-period volume baseline.'],
      );
    }

    final rvolSeries = TechnicalIndicators.relativeVolume(candles, period: 20);
    final latest = candles.last;
    final prev = candles[candles.length - 2];
    final rvol = rvolSeries.last;
    final isAbnormal = rvol != null && rvol >= 2.0;

    final volAccel = prev.volume > 0
        ? ((latest.volume - prev.volume) / prev.volume) * 100.0
        : null;

    // 5-bar price vs volume divergence
    final recent5 = candles.sublist(candles.length - 6, candles.length - 1);
    final prevHigh = recent5.map((c) => c.high).reduce((a, b) => a > b ? a : b);
    final prevLow = recent5.map((c) => c.low).reduce((a, b) => a < b ? a : b);

    final bearishDiv = latest.high > prevHigh && rvol != null && rvol < 0.8;
    final bullishDiv = latest.low < prevLow && rvol != null && rvol < 0.8;
    final volBreakout =
        (latest.close > prevHigh || latest.close < prevLow) &&
            rvol != null &&
            rvol >= 1.5;

    final obs = <String>[
      if (rvol != null) 'Observed RVOL(20): ${rvol.toStringAsFixed(2)}x',
      if (isAbnormal) 'Abnormal volume spike (>= 2.0x 20-bar average).',
      if (volBreakout) 'Price breakout/breakdown accompanied by >= 1.5x RVOL.',
      if (bearishDiv)
        'Interpretation: New 5-bar high on weak RVOL (<0.8x) suggests buyer exhaustion.',
      if (bullishDiv)
        'Interpretation: New 5-bar low on weak RVOL (<0.8x) suggests seller exhaustion.',
    ];

    return VolumeAnalysisResult(
      latestVolume: latest.volume,
      latestRelativeVolume: rvol,
      isAbnormalVolume: isAbnormal,
      volumeAccelerationPct: volAccel,
      hasBearishPriceVolumeDivergence: bearishDiv,
      hasBullishPriceVolumeDivergence: bullishDiv,
      isVolumeBreakout: volBreakout,
      observations: obs,
    );
  }

  /// Computes observable order-book imbalance in [-1.0, +1.0] when depth is supplied.
  static double? orderBookImbalance({
    required double? bidQty,
    required double? askQty,
  }) {
    if (bidQty == null || askQty == null) return null;
    final total = bidQty + askQty;
    if (total <= 0) return null;
    return (bidQty - askQty) / total;
  }
}
