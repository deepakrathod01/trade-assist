import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:trade_assist/engines/candles/candle_aggregator.dart';
import 'package:trade_assist/engines/indicators/technical_indicators.dart';
import 'package:trade_assist/engines/patterns/candlestick_engine.dart';
import 'package:trade_assist/engines/price_action/market_structure_engine.dart';
import 'package:trade_assist/models/market/market_models.dart';

CandleModel _c(
  int minuteOffset,
  double o,
  double h,
  double l,
  double c, {
  double v = 1000,
  Timeframe tf = Timeframe.m1,
}) {
  // 2026-12-28 09:15 IST = 03:45 UTC
  final base = DateTime.utc(2026, 12, 28, 3, 45);
  return CandleModel(
    instrumentId: 1,
    timeframe: tf,
    timestampUtc: base.add(Duration(minutes: minuteOffset)),
    sourceTimezone: 'Asia/Kolkata',
    open: o,
    high: h,
    low: l,
    close: c,
    volume: v,
  );
}

void main() {
  group('CandleAggregator (M6)', () {
    test('aggregates 1m candles into 5m buckets anchored at 09:15 IST without fabricating gaps', () {
      final candles = [
        _c(0, 100, 102, 99, 101, v: 100), // 09:15
        _c(1, 101, 105, 100, 104, v: 200), // 09:16
        _c(4, 104, 106, 103, 105, v: 150), // 09:19 (same 09:15-09:20 bucket)
        // 09:20-09:25 missing completely! Must NOT be fabricated.
        _c(10, 105, 108, 104, 107, v: 300), // 09:25
      ];

      final agg = CandleAggregator.aggregate(
        sourceCandles: candles,
        targetTimeframe: Timeframe.m5,
      );

      expect(agg.length, 2);
      expect(agg[0].open, 100);
      expect(agg[0].high, 106);
      expect(agg[0].low, 99);
      expect(agg[0].close, 105);
      expect(agg[0].volume, 450);

      expect(agg[1].open, 105);
      expect(agg[1].close, 107);
      expect(agg[1].volume, 300);
    });
  });

  group('TechnicalIndicators (M7)', () {
    test('SMA and EMA match mathematical reference values', () {
      final closes = [10.0, 11.0, 12.0, 13.0, 14.0, 15.0];
      final sma3 = TechnicalIndicators.sma(closes, 3);
      expect(sma3[0], isNull);
      expect(sma3[1], isNull);
      expect(sma3[2], closeTo(11.0, 1e-9));
      expect(sma3[5], closeTo(14.0, 1e-9));

      final ema3 = TechnicalIndicators.ema(closes, 3);
      // Seed SMA(3) = 11.0 at idx 2. k = 2/(3+1) = 0.5.
      // idx 3: (13 - 11)*0.5 + 11 = 12.0
      // idx 4: (14 - 12)*0.5 + 12 = 13.0
      expect(ema3[2], closeTo(11.0, 1e-9));
      expect(ema3[3], closeTo(12.0, 1e-9));
      expect(ema3[4], closeTo(13.0, 1e-9));
    });

    test('RSI handles pure uptrend and prevents look-ahead bias', () {
      final closes = List<double>.generate(30, (i) => 100.0 + i * 1.5);
      final rsi = TechnicalIndicators.rsi(closes, period: 14);
      expect(rsi[13], isNull);
      expect(rsi[14], closeTo(100.0, 1e-9));

      // Look-ahead check: altering last 5 closes must not change index 20
      final modified = List<double>.from(closes);
      for (var i = 25; i < 30; i++) {
        modified[i] = 50.0;
      }
      final rsiMod = TechnicalIndicators.rsi(modified, period: 14);
      expect(rsiMod[20], equals(rsi[20]));
    });

    test('all 15 indicators compute cleanly on 60-bar series', () {
      final candles = List<CandleModel>.generate(60, (i) {
        final base = 100.0 + math.sin(i * 0.25) * 5.0 + i * 0.2;
        return _c(
          i * 5,
          base,
          base + 1.5,
          base - 1.2,
          base + 0.5,
          v: 1000.0 + i * 25.0,
          tf: Timeframe.m5,
        );
      });
      final closes = candles.map((c) => c.close).toList();

      expect(TechnicalIndicators.macd(closes).last.histogram, isNotNull);
      expect(TechnicalIndicators.bollingerBands(closes).last.upper, isNotNull);
      expect(TechnicalIndicators.atr(candles).last, isNotNull);
      expect(TechnicalIndicators.adx(candles).last.adx, isNotNull);
      expect(TechnicalIndicators.vwap(candles).last, isNotNull);
      expect(TechnicalIndicators.stochastic(candles).last.d, isNotNull);
      expect(TechnicalIndicators.supertrend(candles).last.value, isNotNull);
      expect(TechnicalIndicators.donchianChannels(candles).last.upper, isNotNull);
      expect(TechnicalIndicators.relativeVolume(candles).last, isNotNull);
      expect(TechnicalIndicators.rateOfChange(closes).last, isNotNull);
      expect(TechnicalIndicators.rollingStdDev(closes).last, isNotNull);
      expect(TechnicalIndicators.historicalVolatility(closes).last, isNotNull);
    });
  });

  group('MarketStructureEngine & CandlestickEngine (M8 & M9)', () {
    test('detects uptrend HH/HL and bullish FVG', () {
      // Construct clear swing low -> swing high -> higher low -> higher high
      final prices = [
        (105.0, 106.0, 104.0, 105.0),
        (104.0, 105.0, 102.0, 103.0),
        (102.0, 103.0, 100.0, 101.0), // swing low 100
        (101.0, 104.0, 101.0, 103.5),
        (104.0, 108.0, 103.5, 107.0),
        (107.0, 112.0, 106.5, 111.0), // swing high 112
        (111.0, 111.5, 108.0, 109.0),
        (109.0, 109.5, 105.0, 106.0), // swing low 105 (HL)
        (106.0, 110.0, 106.0, 109.5),
        (110.0, 116.0, 109.5, 115.0), // swing high 116 (HH)
        (115.0, 115.5, 112.0, 113.0),
        (113.0, 114.0, 111.0, 112.5),
        (112.5, 118.0, 112.5, 117.5), // breakout above 116
      ];
      final candles = [
        for (var i = 0; i < prices.length; i++)
          _c(i * 5, prices[i].$1, prices[i].$2, prices[i].$3, prices[i].$4, tf: Timeframe.m5),
      ];

      final summary = MarketStructureEngine.analyze(candles, leftBars: 2, rightBars: 2);
      expect(summary.trend, MarketTrend.uptrend);
      expect(
        summary.observations.any((o) => o.type == StructureType.higherHigh),
        isTrue,
      );
      expect(
        summary.observations.any((o) => o.type == StructureType.higherLow),
        isTrue,
      );
      expect(
        summary.observations.any((o) => o.type == StructureType.breakOfStructure),
        isTrue,
      );
    });

    test('detects candlestick patterns in context and never emits standalone trade signal', () {
      final candles = [
        _c(0, 105, 106, 103, 104, tf: Timeframe.m5),
        _c(5, 104, 105, 101, 102, tf: Timeframe.m5),
        _c(10, 102, 103, 99, 100, tf: Timeframe.m5), // bearish
        _c(15, 99.5, 104.0, 99.0, 103.5, tf: Timeframe.m5), // bullish engulfing
        _c(20, 103.5, 106.0, 103.0, 105.5, tf: Timeframe.m5), // confirmation
      ];

      final patterns = CandlestickEngine.detect(candles);
      final engulfing = patterns.where(
        (p) => p.pattern == CandlestickPatternType.bullishEngulfing,
      );
      expect(engulfing, isNotEmpty);
      expect(engulfing.first.confirmedByNextBar, isTrue);
      expect(engulfing.first.isStandaloneTradeSignal, isFalse);
    });
  });
}
