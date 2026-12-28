import 'package:flutter_test/flutter_test.dart';
import 'package:trade_assist/engines/events/event_intelligence_engine.dart';
import 'package:trade_assist/engines/options/black_scholes.dart';
import 'package:trade_assist/engines/options/options_chain_engine.dart';
import 'package:trade_assist/engines/statistics/quantitative_engine.dart';
import 'package:trade_assist/engines/volatility/volatility_liquidity_engine.dart';
import 'package:trade_assist/engines/volume/volume_intelligence_engine.dart';
import 'package:trade_assist/models/events/event_models.dart';
import 'package:trade_assist/models/market/market_models.dart';
import 'package:trade_assist/models/options/options_models.dart';

void main() {
  group('BlackScholes & OptionsChainEngine (M10)', () {
    test('computes Black-Scholes Greeks accurately and satisfies delta parity', () {
      final ce = BlackScholes.computeGreeks(
        spot: 24000,
        strike: 24000,
        timeToExpiryYears: 30 / 365.0,
        ivPercent: 15.0,
        optionType: OptionType.ce,
        riskFreeRate: 0.065,
      );
      final pe = BlackScholes.computeGreeks(
        spot: 24000,
        strike: 24000,
        timeToExpiryYears: 30 / 365.0,
        ivPercent: 15.0,
        optionType: OptionType.pe,
        riskFreeRate: 0.065,
      );

      expect(ce, isNotNull);
      expect(pe, isNotNull);
      expect(ce!.delta!, inInclusiveRange(0.50, 0.60));
      expect(ce.delta! - pe!.delta!, closeTo(1.0, 1e-6));
      expect(ce.gamma!, greaterThan(0));
      expect(ce.vega!, greaterThan(0));
      expect(ce.theta!, lessThan(0));
    });

    test('never invents Greeks when IV or spot is missing', () {
      expect(
        BlackScholes.computeGreeks(
          spot: 24000,
          strike: 24000,
          timeToExpiryYears: 0.05,
          ivPercent: null,
          optionType: OptionType.ce,
        ),
        isNull,
      );
      expect(
        BlackScholes.computeGreeks(
          spot: null,
          strike: 24000,
          timeToExpiryYears: 0.05,
          ivPercent: 15,
          optionType: OptionType.ce,
        ),
        isNull,
      );
    });

    test('analyzes PCR, ATM strike, and detects stale options snapshots', () {
      final snapTime = DateTime.utc(2026, 12, 24, 9, 0);
      final snap = OptionsSnapshotModel(
        underlyingSymbol: 'NIFTY',
        exchangeCode: 'NFO',
        expiryUtc: DateTime.utc(2026, 12, 31, 10, 0),
        timestampUtc: snapTime,
        sourceTimezone: 'Asia/Kolkata',
        underlyingSpot: 24040,
        contracts: const [
          OptionsContractModel(
            strike: 24000,
            optionType: OptionType.ce,
            openInterest: 1000000,
            volume: 200000,
            impliedVolatility: 14.0,
          ),
          OptionsContractModel(
            strike: 24000,
            optionType: OptionType.pe,
            openInterest: 1500000,
            volume: 300000,
            impliedVolatility: 14.5,
          ),
          OptionsContractModel(
            strike: 24100,
            optionType: OptionType.ce,
            openInterest: 2000000,
            volume: 100000,
            impliedVolatility: 13.8,
          ),
        ],
      );

      final fresh = OptionsChainEngine.analyze(
        snap,
        referenceUtc: snapTime.add(const Duration(minutes: 10)),
      );
      expect(fresh.isStale, isFalse);
      expect(fresh.atmStrike, 24000);
      expect(fresh.pcrOi, closeTo(1500000 / 3000000, 1e-9));
      expect(fresh.possibleCallResistanceStrike, 24100);
      expect(fresh.possiblePutSupportStrike, 24000);

      final stale = OptionsChainEngine.analyze(
        snap,
        referenceUtc: snapTime.add(const Duration(hours: 2)),
      );
      expect(stale.isStale, isTrue);
    });
  });

  group('Volume, Volatility/Liquidity, Quant & Events (M11-M14)', () {
    test('flags wide bid-ask spread option contract as illiquid', () {
      final candles = List<CandleModel>.generate(
        25,
        (i) => CandleModel(
          instrumentId: 1,
          timeframe: Timeframe.d1,
          timestampUtc: DateTime.utc(2026, 11, 1).add(Duration(days: i)),
          sourceTimezone: 'Asia/Kolkata',
          open: 100 + i * 0.5,
          high: 102 + i * 0.5,
          low: 99 + i * 0.5,
          close: 101 + i * 0.5,
          volume: 10000,
        ),
      );

      const illiquidContract = OptionsContractModel(
        strike: 24500,
        optionType: OptionType.ce,
        volume: 50,
        bid: 4.0,
        ask: 5.5, // 31.5% spread!
      );

      final vl = VolatilityLiquidityEngine.analyze(
        candles: candles,
        optionalContract: illiquidContract,
      );
      expect(vl.isIlliquid, isTrue);
      expect(vl.bidAskSpreadPct, greaterThan(10.0));

      final volRes = VolumeIntelligenceEngine.analyze(candles);
      expect(volRes.latestRelativeVolume, isNotNull);

      final quant = QuantitativeEngine.analyzeReturns(candles);
      expect(quant.sampleCount, 24);
      expect(quant.sharpeRatio, isNotNull);

      final tradeStats = QuantitativeEngine.analyzeTradePnls([1000, -500, 1500, -300]);
      expect(tradeStats.sampleCount, 4);
      expect(tradeStats.winRatePct, closeTo(50.0, 1e-9));
      expect(tradeStats.profitFactor, closeTo(2500 / 800, 1e-9));
    });

    test('EventIntelligenceEngine filters relevant imported events', () {
      final now = DateTime.utc(2026, 12, 24, 10, 0);
      final events = [
        MarketEventModel(
          title: 'RBI MPC Policy',
          category: EventCategory.rbiAnnouncement,
          source: 'RBI',
          publicationTimestampUtc: now,
          eventTimestampUtc: now.add(const Duration(days: 1)),
          importedAtUtc: now,
          affectedInstruments: const ['NIFTY', 'BANKNIFTY'],
          severity: EventSeverity.high,
          description: 'Policy decision',
          verificationStatus: 'OFFICIAL_SOURCE',
          impactHypothesis: 'Rate sensitivity',
        ),
      ];
      final res = EventIntelligenceEngine.assess(
        allEvents: events,
        symbol: 'BANKNIFTY',
        referenceUtc: now,
      );
      expect(res.relevantEvents.length, 1);
      expect(res.hasHighOrCriticalEvent, isTrue);
    });
  });
}
