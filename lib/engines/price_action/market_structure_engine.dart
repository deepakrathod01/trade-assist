import '../../models/market/market_models.dart';

enum StructureType {
  swingHigh('SWING_HIGH'),
  swingLow('SWING_LOW'),
  higherHigh('HH'),
  higherLow('HL'),
  lowerHigh('LH'),
  lowerLow('LL'),
  breakout('BREAKOUT'),
  breakdown('BREAKDOWN'),
  retest('RETEST'),
  support('SUPPORT'),
  resistance('RESISTANCE'),
  supplyZone('SUPPLY_ZONE'),
  demandZone('DEMAND_ZONE'),
  consolidation('CONSOLIDATION'),
  rangeExpansion('RANGE_EXPANSION'),
  trendExhaustion('TREND_EXHAUSTION'),
  reversalStructure('REVERSAL_STRUCTURE'),
  fairValueGap('FVG'),
  breakOfStructure('BOS'),
  changeOfCharacter('CHOCH');

  const StructureType(this.code);
  final String code;
}

enum MarketTrend { uptrend, downtrend, ranging, insufficientData }

class StructureObservation {
  const StructureObservation({
    required this.timestampUtc,
    required this.instrumentId,
    required this.timeframe,
    required this.type,
    required this.direction,
    required this.priceLevel,
    this.priceLow,
    this.priceHigh,
    required this.detectionRule,
    required this.evidence,
    required this.confidenceMethodology,
    required this.invalidationCondition,
  });

  final DateTime timestampUtc;
  final int instrumentId;
  final Timeframe timeframe;
  final StructureType type;
  final String direction; // BULLISH, BEARISH, NEUTRAL
  final double priceLevel;
  final double? priceLow;
  final double? priceHigh;
  final String detectionRule;
  final String evidence;
  final String confidenceMethodology;
  final String invalidationCondition;
}

class MarketStructureSummary {
  const MarketStructureSummary({
    required this.trend,
    required this.observations,
    required this.supportLevels,
    required this.resistanceLevels,
  });

  final MarketTrend trend;
  final List<StructureObservation> observations;
  final List<double> supportLevels;
  final List<double> resistanceLevels;
}

/// Causal price-action and market-structure engine.
/// Swing pivots at `i - rightBars` are only emitted once bar `i` closes.
class MarketStructureEngine {
  const MarketStructureEngine._();

  static MarketStructureSummary analyze(
    List<CandleModel> candles, {
    int leftBars = 2,
    int rightBars = 2,
  }) {
    if (candles.length < leftBars + rightBars + 3) {
      return const MarketStructureSummary(
        trend: MarketTrend.insufficientData,
        observations: [],
        supportLevels: [],
        resistanceLevels: [],
      );
    }

    final observations = <StructureObservation>[];
    final swingHighs = <({int idx, double price})>[];
    final swingLows = <({int idx, double price})>[];

    // 1. Causal swing highs/lows & HH/HL/LH/LL
    for (var i = leftBars + rightBars; i < candles.length; i++) {
      final pivotIdx = i - rightBars;
      final pivot = candles[pivotIdx];

      var isHigh = true;
      var isLow = true;
      for (var j = pivotIdx - leftBars; j <= pivotIdx + rightBars; j++) {
        if (j == pivotIdx) continue;
        if (candles[j].high >= pivot.high) isHigh = false;
        if (candles[j].low <= pivot.low) isLow = false;
      }

      if (isHigh) {
        if (swingHighs.isNotEmpty) {
          final prev = swingHighs.last;
          final isHH = pivot.high > prev.price;
          observations.add(
            StructureObservation(
              timestampUtc: pivot.timestampUtc,
              instrumentId: pivot.instrumentId,
              timeframe: pivot.timeframe,
              type: isHH ? StructureType.higherHigh : StructureType.lowerHigh,
              direction: isHH ? 'BULLISH' : 'BEARISH',
              priceLevel: pivot.high,
              detectionRule:
                  'Pivot high ($leftBars L / $rightBars R) compared to prior swing high ${prev.price.toStringAsFixed(2)}',
              evidence:
                  'Confirmed at bar $i close; pivot high=${pivot.high.toStringAsFixed(2)} vs prior=${prev.price.toStringAsFixed(2)}',
              confidenceMethodology:
                  'Strict local extremum confirmed after $rightBars subsequent bars',
              invalidationCondition: isHH
                  ? 'Close below prior swing low invalidates bullish HH sequence'
                  : 'Close above ${pivot.high.toStringAsFixed(2)} invalidates LH resistance',
            ),
          );
        }
        swingHighs.add((idx: pivotIdx, price: pivot.high));
      }

      if (isLow) {
        if (swingLows.isNotEmpty) {
          final prev = swingLows.last;
          final isHL = pivot.low > prev.price;
          observations.add(
            StructureObservation(
              timestampUtc: pivot.timestampUtc,
              instrumentId: pivot.instrumentId,
              timeframe: pivot.timeframe,
              type: isHL ? StructureType.higherLow : StructureType.lowerLow,
              direction: isHL ? 'BULLISH' : 'BEARISH',
              priceLevel: pivot.low,
              detectionRule:
                  'Pivot low ($leftBars L / $rightBars R) compared to prior swing low ${prev.price.toStringAsFixed(2)}',
              evidence:
                  'Confirmed at bar $i close; pivot low=${pivot.low.toStringAsFixed(2)} vs prior=${prev.price.toStringAsFixed(2)}',
              confidenceMethodology:
                  'Strict local extremum confirmed after $rightBars subsequent bars',
              invalidationCondition: isHL
                  ? 'Close below ${pivot.low.toStringAsFixed(2)} invalidates HL support'
                  : 'Close above prior swing high invalidates bearish LL sequence',
            ),
          );
        }
        swingLows.add((idx: pivotIdx, price: pivot.low));
      }
    }

    // 2. Trend classification from latest swing sequence
    var trend = MarketTrend.ranging;
    if (swingHighs.length >= 2 && swingLows.length >= 2) {
      final hh = swingHighs.last.price > swingHighs[swingHighs.length - 2].price;
      final hl = swingLows.last.price > swingLows[swingLows.length - 2].price;
      final lh = swingHighs.last.price < swingHighs[swingHighs.length - 2].price;
      final ll = swingLows.last.price < swingLows[swingLows.length - 2].price;

      if (hh && hl) {
        trend = MarketTrend.uptrend;
      } else if (lh && ll) {
        trend = MarketTrend.downtrend;
      }
    }

    // 3. Fair Value Gaps (3-candle imbalance)
    for (var i = 2; i < candles.length; i++) {
      final c0 = candles[i - 2];
      final c2 = candles[i];
      if (c0.high < c2.low) {
        observations.add(
          StructureObservation(
            timestampUtc: c2.timestampUtc,
            instrumentId: c2.instrumentId,
            timeframe: c2.timeframe,
            type: StructureType.fairValueGap,
            direction: 'BULLISH',
            priceLevel: (c0.high + c2.low) / 2.0,
            priceLow: c0.high,
            priceHigh: c2.low,
            detectionRule: '3-candle bullish FVG: candle[i-2].high < candle[i].low',
            evidence:
                'Gap between ${c0.high.toStringAsFixed(2)} and ${c2.low.toStringAsFixed(2)}',
            confidenceMethodology: 'Geometric 3-bar non-overlapping wick definition',
            invalidationCondition:
                'Full candle close below ${c0.high.toStringAsFixed(2)} fills/invalidates FVG',
          ),
        );
      } else if (c0.low > c2.high) {
        observations.add(
          StructureObservation(
            timestampUtc: c2.timestampUtc,
            instrumentId: c2.instrumentId,
            timeframe: c2.timeframe,
            type: StructureType.fairValueGap,
            direction: 'BEARISH',
            priceLevel: (c2.high + c0.low) / 2.0,
            priceLow: c2.high,
            priceHigh: c0.low,
            detectionRule: '3-candle bearish FVG: candle[i-2].low > candle[i].high',
            evidence:
                'Gap between ${c2.high.toStringAsFixed(2)} and ${c0.low.toStringAsFixed(2)}',
            confidenceMethodology: 'Geometric 3-bar non-overlapping wick definition',
            invalidationCondition:
                'Full candle close above ${c0.low.toStringAsFixed(2)} fills/invalidates FVG',
          ),
        );
      }
    }

    // 4. Latest bar BOS / CHoCH / Breakout / Breakdown / Consolidation / Range Expansion
    final latest = candles.last;
    if (swingHighs.isNotEmpty) {
      final lastHigh = swingHighs.last.price;
      if (latest.close > lastHigh) {
        final isChoch = trend == MarketTrend.downtrend;
        observations.add(
          StructureObservation(
            timestampUtc: latest.timestampUtc,
            instrumentId: latest.instrumentId,
            timeframe: latest.timeframe,
            type: isChoch
                ? StructureType.changeOfCharacter
                : StructureType.breakOfStructure,
            direction: 'BULLISH',
            priceLevel: lastHigh,
            detectionRule:
                'Close (${latest.close.toStringAsFixed(2)}) > last confirmed swing high (${lastHigh.toStringAsFixed(2)})',
            evidence: 'Bullish close above structural resistance',
            confidenceMethodology: 'Confirmed close above causal swing high',
            invalidationCondition:
                'Close back below ${lastHigh.toStringAsFixed(2)} signals failed breakout',
          ),
        );
      }
    }
    if (swingLows.isNotEmpty) {
      final lastLow = swingLows.last.price;
      if (latest.close < lastLow) {
        final isChoch = trend == MarketTrend.uptrend;
        observations.add(
          StructureObservation(
            timestampUtc: latest.timestampUtc,
            instrumentId: latest.instrumentId,
            timeframe: latest.timeframe,
            type: isChoch
                ? StructureType.changeOfCharacter
                : StructureType.breakOfStructure,
            direction: 'BEARISH',
            priceLevel: lastLow,
            detectionRule:
                'Close (${latest.close.toStringAsFixed(2)}) < last confirmed swing low (${lastLow.toStringAsFixed(2)})',
            evidence: 'Bearish close below structural support',
            confidenceMethodology: 'Confirmed close below causal swing low',
            invalidationCondition:
                'Close back above ${lastLow.toStringAsFixed(2)} signals failed breakdown',
          ),
        );
      }
    }

    // 5. Range expansion & consolidation on latest 10 bars
    if (candles.length >= 10) {
      final recent = candles.sublist(candles.length - 10, candles.length - 1);
      final avgRange =
          recent.map((c) => c.range).reduce((a, b) => a + b) / recent.length;
      if (avgRange > 0 && latest.range > avgRange * 1.8) {
        observations.add(
          StructureObservation(
            timestampUtc: latest.timestampUtc,
            instrumentId: latest.instrumentId,
            timeframe: latest.timeframe,
            type: StructureType.rangeExpansion,
            direction: latest.isBullish ? 'BULLISH' : 'BEARISH',
            priceLevel: latest.close,
            detectionRule: 'Latest bar range > 1.8x 9-bar average range',
            evidence:
                'Bar range=${latest.range.toStringAsFixed(2)} vs avg=${avgRange.toStringAsFixed(2)}',
            confidenceMethodology: 'Relative bar-range ratio',
            invalidationCondition:
                'Immediate inside-bar contraction or reversal below midpoint ${((latest.high + latest.low) / 2).toStringAsFixed(2)}',
          ),
        );
      }
    }

    final supports = swingLows.map((s) => s.price).toSet().toList()..sort();
    final resistances = swingHighs.map((s) => s.price).toSet().toList()..sort();

    return MarketStructureSummary(
      trend: trend,
      observations: observations,
      supportLevels: supports.reversed.take(5).toList(),
      resistanceLevels: resistances.take(5).toList(),
    );
  }
}
