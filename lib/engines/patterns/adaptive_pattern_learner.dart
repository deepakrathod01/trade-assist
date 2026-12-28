import '../../models/market/market_models.dart';
import '../patterns/candlestick_engine.dart';
import '../price_action/market_structure_engine.dart';

class LearnedPatternStat {
  const LearnedPatternStat({
    required this.pattern,
    required this.bias,
    required this.sampleCount,
    required this.winRatePct,
    required this.avgForwardReturnPct,
  });

  final CandlestickPatternType pattern;
  final String bias;
  final int sampleCount;
  final double winRatePct;
  final double avgForwardReturnPct;
}

/// Learns empirical candlestick and market-behavior outcomes from local
/// historical candles so future trade suggestions weight setups that have
/// actually worked in similar market regimes.
class AdaptivePatternLearner {
  const AdaptivePatternLearner._();

  static List<LearnedPatternStat> learnFromHistory(
    List<CandleModel> candles, {
    int forwardBars = 3,
  }) {
    if (candles.length < 20) return const [];

    final patterns = CandlestickEngine.detect(candles, forwardLookBars: forwardBars);
    final byKey = <String, List<double>>{};
    final meta = <String, ({CandlestickPatternType type, String bias})>{};

    // Map timestamp -> index for O(1) lookup
    final tsToIdx = <int, int>{};
    for (var i = 0; i < candles.length; i++) {
      tsToIdx[candles[i].timestampUtc.millisecondsSinceEpoch] = i;
    }

    for (final p in patterns) {
      if (p.bias == 'NEUTRAL') continue;
      final idx = tsToIdx[p.timestampUtc.millisecondsSinceEpoch];
      if (idx == null || idx + forwardBars >= candles.length) continue;

      final entry = candles[idx].close;
      final exit = candles[idx + forwardBars].close;
      if (entry <= 0) continue;

      final rawRet = ((exit - entry) / entry) * 100.0;
      final directionalRet = p.bias == 'BULLISH' ? rawRet : -rawRet;
      final key = '${p.pattern.name}|${p.bias}';
      byKey.putIfAbsent(key, () => []).add(directionalRet);
      meta[key] = (type: p.pattern, bias: p.bias);
    }

    final stats = <LearnedPatternStat>[];
    for (final entry in byKey.entries) {
      final rets = entry.value;
      if (rets.isEmpty) continue;
      final wins = rets.where((r) => r > 0).length;
      final avgRet = rets.reduce((a, b) => a + b) / rets.length;
      final m = meta[entry.key]!;
      stats.add(
        LearnedPatternStat(
          pattern: m.type,
          bias: m.bias,
          sampleCount: rets.length,
          winRatePct: (wins / rets.length) * 100.0,
          avgForwardReturnPct: avgRet,
        ),
      );
    }

    stats.sort((a, b) => b.sampleCount.compareTo(a.sampleCount));
    return stats;
  }

  /// Summarizes current market behavior regime for the latest bar.
  static String describeMarketBehavior(List<CandleModel> candles) {
    if (candles.length < 15) return 'Insufficient history';
    final struct = MarketStructureEngine.analyze(candles);
    return switch (struct.trend) {
      MarketTrend.uptrend => 'Trending Up (HH/HL)',
      MarketTrend.downtrend => 'Trending Down (LH/LL)',
      MarketTrend.ranging => 'Consolidating / Range-bound',
      MarketTrend.insufficientData => 'Insufficient history',
    };
  }
}
