import 'dart:math' as math;
import '../../models/market/market_models.dart';

class ReturnDistributionStats {
  const ReturnDistributionStats({
    required this.sampleCount,
    this.meanReturnPct,
    this.stdDevPct,
    this.minReturnPct,
    this.maxReturnPct,
    this.sharpeRatio,
    this.sortinoRatio,
    this.maxDrawdownPct,
  });

  final int sampleCount;
  final double? meanReturnPct;
  final double? stdDevPct;
  final double? minReturnPct;
  final double? maxReturnPct;
  final double? sharpeRatio;
  final double? sortinoRatio;
  final double? maxDrawdownPct;
}

class TradePerformanceStats {
  const TradePerformanceStats({
    required this.sampleCount,
    required this.winRatePct,
    this.profitFactor,
    this.expectancy,
    this.averageWin,
    this.averageLoss,
  });

  final int sampleCount;
  final double winRatePct;
  final double? profitFactor;
  final double? expectancy;
  final double? averageWin;
  final double? averageLoss;
}

/// Local statistical & quantitative research engine.
/// Always reports explicit `sampleCount` alongside any statistic.
class QuantitativeEngine {
  const QuantitativeEngine._();

  static ReturnDistributionStats analyzeReturns(
    List<CandleModel> candles, {
    int periodsPerYear = 252,
    double annualRiskFreeRate = 0.065,
  }) {
    if (candles.length < 3) {
      return const ReturnDistributionStats(sampleCount: 0);
    }

    final returns = <double>[];
    var peak = candles.first.close;
    var maxDd = 0.0;

    for (var i = 1; i < candles.length; i++) {
      final prev = candles[i - 1].close;
      final curr = candles[i].close;
      if (prev > 0) {
        returns.add((curr - prev) / prev);
      }
      if (curr > peak) peak = curr;
      if (peak > 0) {
        final dd = ((peak - curr) / peak) * 100.0;
        if (dd > maxDd) maxDd = dd;
      }
    }

    final n = returns.length;
    if (n < 2) return ReturnDistributionStats(sampleCount: n);

    final mean = returns.reduce((a, b) => a + b) / n;
    var sqSum = 0.0;
    var downSqSum = 0.0;
    final rfPerPeriod = annualRiskFreeRate / periodsPerYear;
    var minR = returns.first;
    var maxR = returns.first;

    for (final r in returns) {
      if (r < minR) minR = r;
      if (r > maxR) maxR = r;
      final d = r - mean;
      sqSum += d * d;
      if (r < rfPerPeriod) {
        final dd = r - rfPerPeriod;
        downSqSum += dd * dd;
      }
    }

    final stdev = math.sqrt(sqSum / (n - 1));
    final downDev = math.sqrt(downSqSum / n);
    final excess = mean - rfPerPeriod;
    final sqrtYear = math.sqrt(periodsPerYear);

    final sharpe = stdev > 0 ? (excess / stdev) * sqrtYear : null;
    final sortino = downDev > 0 ? (excess / downDev) * sqrtYear : null;

    return ReturnDistributionStats(
      sampleCount: n,
      meanReturnPct: mean * 100.0,
      stdDevPct: stdev * 100.0,
      minReturnPct: minR * 100.0,
      maxReturnPct: maxR * 100.0,
      sharpeRatio: sharpe,
      sortinoRatio: sortino,
      maxDrawdownPct: maxDd,
    );
  }

  static TradePerformanceStats analyzeTradePnls(List<double> pnls) {
    if (pnls.isEmpty) {
      return const TradePerformanceStats(sampleCount: 0, winRatePct: 0.0);
    }

    final wins = pnls.where((p) => p > 0).toList();
    final losses = pnls.where((p) => p < 0).toList();

    final grossWin = wins.fold<double>(0.0, (a, b) => a + b);
    final grossLoss = losses.fold<double>(0.0, (a, b) => a + b.abs());

    final winRate = (wins.length / pnls.length) * 100.0;
    final avgWin = wins.isNotEmpty ? grossWin / wins.length : null;
    final avgLoss = losses.isNotEmpty ? grossLoss / losses.length : null;
    final pf = grossLoss > 0 ? grossWin / grossLoss : null;
    final expectancy = pnls.reduce((a, b) => a + b) / pnls.length;

    return TradePerformanceStats(
      sampleCount: pnls.length,
      winRatePct: winRate,
      profitFactor: pf,
      expectancy: expectancy,
      averageWin: avgWin,
      averageLoss: avgLoss,
    );
  }

  /// Pearson correlation between two equal-length series.
  static double? pearsonCorrelation(List<double> x, List<double> y) {
    if (x.length != y.length || x.length < 3) return null;
    final n = x.length;
    final meanX = x.reduce((a, b) => a + b) / n;
    final meanY = y.reduce((a, b) => a + b) / n;

    var num = 0.0;
    var denX = 0.0;
    var denY = 0.0;
    for (var i = 0; i < n; i++) {
      final dx = x[i] - meanX;
      final dy = y[i] - meanY;
      num += dx * dy;
      denX += dx * dx;
      denY += dy * dy;
    }
    final denom = math.sqrt(denX * denY);
    return denom > 0 ? num / denom : null;
  }
}
