import '../../models/market/market_models.dart';
import '../indicators/technical_indicators.dart';

enum CandlestickPatternType {
  doji('Doji'),
  hammer('Hammer'),
  invertedHammer('Inverted Hammer'),
  shootingStar('Shooting Star'),
  hangingMan('Hanging Man'),
  bullishEngulfing('Bullish Engulfing'),
  bearishEngulfing('Bearish Engulfing'),
  morningStar('Morning Star'),
  eveningStar('Evening Star'),
  piercingPattern('Piercing Pattern'),
  darkCloudCover('Dark Cloud Cover'),
  harami('Harami'),
  marubozu('Marubozu'),
  insideBar('Inside Bar'),
  outsideBar('Outside Bar');

  const CandlestickPatternType(this.label);
  final String label;
}

class DetectedCandlestickPattern {
  const DetectedCandlestickPattern({
    required this.timestampUtc,
    required this.pattern,
    required this.bias,
    required this.priorTrend,
    required this.relativeVolume,
    required this.volatilityRegime,
    required this.confirmedByNextBar,
    this.historicalForwardWinRatePct,
    this.historicalSampleCount = 0,
  });

  final DateTime timestampUtc;
  final CandlestickPatternType pattern;
  final String bias; // BULLISH, BEARISH, NEUTRAL
  final String priorTrend; // UPTREND, DOWNTREND, FLAT
  final double? relativeVolume;
  final String volatilityRegime; // LOW, NORMAL, HIGH, UNKNOWN
  final bool? confirmedByNextBar;
  final double? historicalForwardWinRatePct;
  final int historicalSampleCount;

  /// A candlestick pattern alone must never create a trade recommendation.
  bool get isStandaloneTradeSignal => false;
}

/// Contextual candlestick intelligence engine.
class CandlestickEngine {
  const CandlestickEngine._();

  static List<DetectedCandlestickPattern> detect(
    List<CandleModel> candles, {
    int forwardLookBars = 3,
  }) {
    if (candles.length < 5) return const [];

    final closes = candles.map((c) => c.close).toList();
    final ema20 = TechnicalIndicators.ema(closes, 20);
    final rvol = TechnicalIndicators.relativeVolume(candles, period: 20);
    final atr = TechnicalIndicators.atr(candles, period: 14);

    final rawDetections = <({int idx, CandlestickPatternType type, String bias})>[];

    for (var i = 2; i < candles.length; i++) {
      final c = candles[i];
      final prev = candles[i - 1];
      final prev2 = candles[i - 2];

      final range = c.range;
      if (range <= 0) continue;

      final body = c.body;
      final upperWick = c.high - (c.isBullish ? c.close : c.open);
      final lowerWick = (c.isBullish ? c.open : c.close) - c.low;
      final bodyRatio = body / range;

      final priorTrend = _priorTrend(candles, ema20, i);

      // 1. Doji
      if (bodyRatio <= 0.1) {
        rawDetections.add((idx: i, type: CandlestickPatternType.doji, bias: 'NEUTRAL'));
      }

      // 2. Marubozu
      if (bodyRatio >= 0.85 && upperWick <= range * 0.08 && lowerWick <= range * 0.08) {
        rawDetections.add((
          idx: i,
          type: CandlestickPatternType.marubozu,
          bias: c.isBullish ? 'BULLISH' : 'BEARISH',
        ));
      }

      // 3. Hammer / Hanging Man (long lower wick, small body near top)
      if (lowerWick >= body * 2.0 && upperWick <= body * 0.5 && bodyRatio > 0.05) {
        if (priorTrend == 'DOWNTREND') {
          rawDetections.add((
            idx: i,
            type: CandlestickPatternType.hammer,
            bias: 'BULLISH',
          ));
        } else if (priorTrend == 'UPTREND') {
          rawDetections.add((
            idx: i,
            type: CandlestickPatternType.hangingMan,
            bias: 'BEARISH',
          ));
        }
      }

      // 4. Inverted Hammer / Shooting Star (long upper wick, small body near bottom)
      if (upperWick >= body * 2.0 && lowerWick <= body * 0.5 && bodyRatio > 0.05) {
        if (priorTrend == 'DOWNTREND') {
          rawDetections.add((
            idx: i,
            type: CandlestickPatternType.invertedHammer,
            bias: 'BULLISH',
          ));
        } else if (priorTrend == 'UPTREND') {
          rawDetections.add((
            idx: i,
            type: CandlestickPatternType.shootingStar,
            bias: 'BEARISH',
          ));
        }
      }

      // 5. Inside Bar & Outside Bar
      if (c.high < prev.high && c.low > prev.low) {
        rawDetections.add((
          idx: i,
          type: CandlestickPatternType.insideBar,
          bias: 'NEUTRAL',
        ));
      } else if (c.high > prev.high && c.low < prev.low) {
        rawDetections.add((
          idx: i,
          type: CandlestickPatternType.outsideBar,
          bias: c.isBullish ? 'BULLISH' : 'BEARISH',
        ));
      }

      // 6. Bullish / Bearish Engulfing
      if (!prev.isBullish &&
          c.isBullish &&
          c.open <= prev.close &&
          c.close >= prev.open &&
          c.body > prev.body) {
        rawDetections.add((
          idx: i,
          type: CandlestickPatternType.bullishEngulfing,
          bias: 'BULLISH',
        ));
      } else if (prev.isBullish &&
          !c.isBullish &&
          c.open >= prev.close &&
          c.close <= prev.open &&
          c.body > prev.body) {
        rawDetections.add((
          idx: i,
          type: CandlestickPatternType.bearishEngulfing,
          bias: 'BEARISH',
        ));
      }

      // 7. Harami
      if (prev.body > 0 &&
          body < prev.body * 0.6 &&
          (c.isBullish ? c.close : c.open) <= (prev.isBullish ? prev.close : prev.open) &&
          (c.isBullish ? c.open : c.close) >= (prev.isBullish ? prev.open : prev.close)) {
        rawDetections.add((
          idx: i,
          type: CandlestickPatternType.harami,
          bias: c.isBullish ? 'BULLISH' : 'BEARISH',
        ));
      }

      // 8. Piercing Pattern & Dark Cloud Cover
      final prevMid = (prev.open + prev.close) / 2.0;
      if (!prev.isBullish && c.isBullish && c.open < prev.low && c.close > prevMid && c.close < prev.open) {
        rawDetections.add((
          idx: i,
          type: CandlestickPatternType.piercingPattern,
          bias: 'BULLISH',
        ));
      } else if (prev.isBullish && !c.isBullish && c.open > prev.high && c.close < prevMid && c.close > prev.open) {
        rawDetections.add((
          idx: i,
          type: CandlestickPatternType.darkCloudCover,
          bias: 'BEARISH',
        ));
      }

      // 9. Morning Star & Evening Star (3-bar)
      if (!prev2.isBullish &&
          prev2.body > prev2.range * 0.4 &&
          prev.body < prev2.body * 0.4 &&
          c.isBullish &&
          c.close > (prev2.open + prev2.close) / 2.0) {
        rawDetections.add((
          idx: i,
          type: CandlestickPatternType.morningStar,
          bias: 'BULLISH',
        ));
      } else if (prev2.isBullish &&
          prev2.body > prev2.range * 0.4 &&
          prev.body < prev2.body * 0.4 &&
          !c.isBullish &&
          c.close < (prev2.open + prev2.close) / 2.0) {
        rawDetections.add((
          idx: i,
          type: CandlestickPatternType.eveningStar,
          bias: 'BEARISH',
        ));
      }
    }

    // Compute causal historical outcome statistics per pattern type (only using earlier occurrences!)
    final out = <DetectedCandlestickPattern>[];
    final historyByPattern = <CandlestickPatternType, List<({int idx, bool won})>>{};

    for (final d in rawDetections) {
      final i = d.idx;
      final c = candles[i];

      // Evaluate past completed occurrences (where idx + forwardLookBars <= i)
      final pastList = historyByPattern[d.type] ?? const [];
      final completedPast =
          pastList.where((p) => p.idx + forwardLookBars <= i).toList();
      final sampleCount = completedPast.length;
      final winRate = sampleCount > 0
          ? (completedPast.where((p) => p.won).length / sampleCount) * 100.0
          : null;

      // Record this occurrence's future outcome for strictly later bars
      if (i + forwardLookBars < candles.length && d.bias != 'NEUTRAL') {
        final futureClose = candles[i + forwardLookBars].close;
        final won = d.bias == 'BULLISH'
            ? futureClose > c.close
            : futureClose < c.close;
        historyByPattern.putIfAbsent(d.type, () => []).add((idx: i, won: won));
      }

      bool? confirmed;
      if (i + 1 < candles.length && d.bias != 'NEUTRAL') {
        final next = candles[i + 1];
        confirmed =
            d.bias == 'BULLISH' ? next.close > c.high : next.close < c.low;
      }

      final atrVal = atr[i];
      var volRegime = 'UNKNOWN';
      if (atrVal != null && atrVal > 0) {
        final ratio = c.range / atrVal;
        volRegime = ratio > 1.5 ? 'HIGH' : (ratio < 0.7 ? 'LOW' : 'NORMAL');
      }

      out.add(
        DetectedCandlestickPattern(
          timestampUtc: c.timestampUtc,
          pattern: d.type,
          bias: d.bias,
          priorTrend: _priorTrend(candles, ema20, i),
          relativeVolume: rvol[i],
          volatilityRegime: volRegime,
          confirmedByNextBar: confirmed,
          historicalForwardWinRatePct: winRate,
          historicalSampleCount: sampleCount,
        ),
      );
    }

    return out;
  }

  static String _priorTrend(
    List<CandleModel> candles,
    List<double?> ema20,
    int i,
  ) {
    if (i < 5) return 'FLAT';
    final ema = ema20[i];
    if (ema != null) {
      if (candles[i - 1].close > ema * 1.002) return 'UPTREND';
      if (candles[i - 1].close < ema * 0.998) return 'DOWNTREND';
      return 'FLAT';
    }
    final diff = candles[i - 1].close - candles[i - 5].close;
    if (diff > 0) return 'UPTREND';
    if (diff < 0) return 'DOWNTREND';
    return 'FLAT';
  }
}
