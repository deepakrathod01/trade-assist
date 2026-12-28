import 'package:flutter_test/flutter_test.dart';
import 'package:trade_assist/engines/options/options_trade_advisor.dart';
import 'package:trade_assist/engines/patterns/adaptive_pattern_learner.dart';
import 'package:trade_assist/models/market/market_models.dart';
import 'package:trade_assist/models/options/options_models.dart';

void main() {
  group('AdaptivePatternLearner & OptionsTradeAdvisor', () {
    test('recommends CE strike with SL/Target points and holding horizon on bullish trend + options snapshot', () {
      final now = DateTime.utc(2026, 12, 27, 9, 0);
      final candles = List<CandleModel>.generate(60, (i) {
        final open = 24000.0 + i * 4.0;
        final close = open + 3.2;
        return CandleModel(
          instrumentId: 1,
          timeframe: Timeframe.m15,
          timestampUtc: now.subtract(Duration(minutes: (60 - i) * 15)),
          sourceTimezone: 'Asia/Kolkata',
          open: open,
          high: close + 6.0,
          low: open - 4.0,
          close: close,
          volume: 150000 + i * 1000.0,
        );
      });

      final snap = OptionsSnapshotModel(
        underlyingSymbol: 'NIFTY',
        exchangeCode: 'NFO',
        expiryUtc: now.add(const Duration(days: 4)),
        timestampUtc: now,
        sourceTimezone: 'Asia/Kolkata',
        underlyingSpot: candles.last.close,
        contracts: const [
          OptionsContractModel(
            strike: 24200,
            optionType: OptionType.ce,
            lastPrice: 165.0,
            openInterest: 2000000,
            volume: 500000,
            bid: 164.5,
            ask: 165.5,
          ),
          OptionsContractModel(
            strike: 24200,
            optionType: OptionType.pe,
            lastPrice: 125.0,
            openInterest: 3000000,
            volume: 450000,
            bid: 124.5,
            ask: 125.5,
          ),
        ],
      );

      final behavior = AdaptivePatternLearner.describeMarketBehavior(candles);
      expect(behavior, isNotEmpty);

      final advice = OptionsTradeAdvisor.advise(
        symbol: 'NIFTY',
        timeframe: Timeframe.m15,
        candles: candles,
        optionsSnapshot: snap,
        referenceUtc: now,
      );

      expect(advice.shouldTrade, isTrue);
      expect(advice.optionType, OptionType.ce);
      expect(advice.strike, 24200);
      expect(advice.entryPremium, 165.0);
      expect(advice.stopLossPoints, isNotNull);
      expect(advice.target1Points, isNotNull);
      expect(advice.target2Points, isNotNull);
      expect(advice.holdingHorizon, HoldingHorizon.intradayToday);
    });

    test('outputs NO TRADE when candle history is insufficient', () {
      final advice = OptionsTradeAdvisor.advise(
        symbol: 'NIFTY',
        timeframe: Timeframe.m15,
        candles: const [],
      );
      expect(advice.shouldTrade, isFalse);
      expect(advice.holdingHorizon, HoldingHorizon.standAside);
    });
  });
}
