import '../../app/configuration/app_config.dart';
import '../../models/events/event_models.dart';
import '../../models/market/market_models.dart';
import '../events/event_intelligence_engine.dart';
import '../indicators/technical_indicators.dart';
import '../options/options_chain_engine.dart';
import '../price_action/market_structure_engine.dart';
import '../statistics/quantitative_engine.dart';
import '../volatility/volatility_liquidity_engine.dart';
import '../volume/volume_intelligence_engine.dart';

enum DecisionOutcome {
  bullishBias('Bullish bias'),
  bearishBias('Bearish bias'),
  conditionalSetup('Conditional setup'),
  noTrade('No trade'),
  insufficientData('Insufficient data'),
  conflictingEvidence('Conflicting evidence'),
  highRiskEnvironment('High-risk environment');

  const DecisionOutcome(this.label);
  final String label;
}

class DecisionReport {
  const DecisionReport({
    required this.instrumentSymbol,
    required this.outcome,
    required this.timeframe,
    required this.generatedAtUtc,
    this.sourceDataTimestampUtc,
    required this.evidenceSummary,
    required this.supportingIndicators,
    required this.contradictingIndicators,
    this.estimatedProbability,
    this.riskRewardEstimate,
    required this.entryCondition,
    required this.invalidationCondition,
    required this.stopLossMethodology,
    required this.targetMethodology,
    required this.dataQualityStatus,
    required this.modelVersion,
    this.reasonForNoTrade,
  });

  final String instrumentSymbol;
  final DecisionOutcome outcome;
  final Timeframe timeframe;
  final DateTime generatedAtUtc;
  final DateTime? sourceDataTimestampUtc;
  final String evidenceSummary;
  final List<String> supportingIndicators;
  final List<String> contradictingIndicators;

  /// Only populated when statistically calibrated and validated; otherwise null.
  final double? estimatedProbability;
  final double? riskRewardEstimate;
  final String entryCondition;
  final String invalidationCondition;
  final String stopLossMethodology;
  final String targetMethodology;
  final String dataQualityStatus;
  final String modelVersion;
  final String? reasonForNoTrade;
}

/// Central Decision Engine synthesizing all local analytical engines.
class CentralDecisionEngine {
  const CentralDecisionEngine._();

  static const String currentModelVersion = 'rule-evidence-v1.0';

  static DecisionReport evaluate({
    required String symbol,
    required Timeframe timeframe,
    required List<CandleModel> candles,
    List<CandleModel>? higherTimeframeCandles,
    OptionsChainAnalysis? optionsAnalysis,
    List<MarketEventModel> events = const [],
    DateTime? referenceUtc,
    Duration staleThreshold = AppConfig.defaultCandleStaleThreshold,
    double? calibratedProbability,
  }) {
    final now = (referenceUtc ?? DateTime.now()).toUtc();

    // 1. Validate input data sufficiency
    if (candles.length < 30) {
      return DecisionReport(
        instrumentSymbol: symbol,
        outcome: DecisionOutcome.insufficientData,
        timeframe: timeframe,
        generatedAtUtc: now,
        sourceDataTimestampUtc:
            candles.isNotEmpty ? candles.last.timestampUtc : null,
        evidenceSummary:
            'Only ${candles.length} candles available; minimum 30 bars required for reliable indicators and structure.',
        supportingIndicators: const [],
        contradictingIndicators: const [],
        entryCondition: 'N/A',
        invalidationCondition: 'N/A',
        stopLossMethodology: 'N/A',
        targetMethodology: 'N/A',
        dataQualityStatus: 'INSUFFICIENT_BARS (${candles.length}/30)',
        modelVersion: currentModelVersion,
        reasonForNoTrade: 'Insufficient historical bars.',
      );
    }

    final latest = candles.last;
    final age = now.difference(latest.timestampUtc);

    // 2. Verify timestamp freshness
    if (age > staleThreshold) {
      return DecisionReport(
        instrumentSymbol: symbol,
        outcome: DecisionOutcome.insufficientData,
        timeframe: timeframe,
        generatedAtUtc: now,
        sourceDataTimestampUtc: latest.timestampUtc,
        evidenceSummary:
            'Latest candle is ${age.inDays}d (${age.inHours}h) old, exceeding freshness threshold (${staleThreshold.inDays}d).',
        supportingIndicators: const [],
        contradictingIndicators: const [],
        entryCondition: 'N/A',
        invalidationCondition: 'N/A',
        stopLossMethodology: 'N/A',
        targetMethodology: 'N/A',
        dataQualityStatus: 'STALE_DATA',
        modelVersion: currentModelVersion,
        reasonForNoTrade: 'Market data is stale; import fresher data.',
      );
    }

    // 3-8. Run constituent engines
    final closes = candles.map((c) => c.close).toList();
    final ema20 = TechnicalIndicators.ema(closes, 20).last;
    final ema50 = TechnicalIndicators.ema(closes, 50).last;
    final rsi = TechnicalIndicators.rsi(closes, period: 14).last;
    final macd = TechnicalIndicators.macd(closes).last;
    final st = TechnicalIndicators.supertrend(candles).last;
    final atr = TechnicalIndicators.atr(candles, period: 14).last;

    final structure = MarketStructureEngine.analyze(candles);
    final volume = VolumeIntelligenceEngine.analyze(candles);
    final volLiq = VolatilityLiquidityEngine.analyze(candles: candles);
    final quant = QuantitativeEngine.analyzeReturns(candles);
    final eventRisk = EventIntelligenceEngine.assess(
      allEvents: events,
      symbol: symbol,
      referenceUtc: now,
    );

    final bullishEvidence = <String>[];
    final bearishEvidence = <String>[];

    if (ema20 != null && latest.close > ema20) {
      bullishEvidence.add('Close > EMA(20)');
    } else if (ema20 != null && latest.close < ema20) {
      bearishEvidence.add('Close < EMA(20)');
    }

    if (ema20 != null && ema50 != null) {
      if (ema20 > ema50) {
        bullishEvidence.add('EMA(20) > EMA(50)');
      } else if (ema20 < ema50) {
        bearishEvidence.add('EMA(20) < EMA(50)');
      }
    }

    if (st.isBullish == true) {
      bullishEvidence.add('Supertrend bullish');
    } else if (st.isBullish == false) {
      bearishEvidence.add('Supertrend bearish');
    }

    if (macd.histogram != null) {
      if (macd.histogram! > 0) {
        bullishEvidence.add('MACD histogram positive');
      } else if (macd.histogram! < 0) {
        bearishEvidence.add('MACD histogram negative');
      }
    }

    if (rsi != null) {
      if (rsi > 55 && rsi < 75) {
        bullishEvidence.add('RSI(14)=${rsi.toStringAsFixed(1)} bullish momentum');
      } else if (rsi < 45 && rsi > 25) {
        bearishEvidence.add('RSI(14)=${rsi.toStringAsFixed(1)} bearish momentum');
      } else if (rsi >= 75) {
        bearishEvidence.add('RSI(14)=${rsi.toStringAsFixed(1)} overbought risk');
      } else if (rsi <= 25) {
        bullishEvidence.add('RSI(14)=${rsi.toStringAsFixed(1)} oversold bounce risk');
      }
    }

    if (structure.trend == MarketTrend.uptrend) {
      bullishEvidence.add('Market structure: Uptrend (HH/HL)');
    } else if (structure.trend == MarketTrend.downtrend) {
      bearishEvidence.add('Market structure: Downtrend (LH/LL)');
    }

    if (higherTimeframeCandles != null && higherTimeframeCandles.length >= 20) {
      final htfStruct = MarketStructureEngine.analyze(higherTimeframeCandles);
      if (htfStruct.trend == MarketTrend.uptrend) {
        bullishEvidence.add('Higher-TF structure: Uptrend');
      } else if (htfStruct.trend == MarketTrend.downtrend) {
        bearishEvidence.add('Higher-TF structure: Downtrend');
      }
    }

    if (optionsAnalysis != null && !optionsAnalysis.isStale) {
      final pcr = optionsAnalysis.pcrOi;
      if (pcr != null) {
        if (pcr >= 1.2) {
          bullishEvidence.add('Options OI PCR=${pcr.toStringAsFixed(2)} (>=1.2)');
        } else if (pcr <= 0.7) {
          bearishEvidence.add('Options OI PCR=${pcr.toStringAsFixed(2)} (<=0.7)');
        }
      }
    }

    if (volume.isVolumeBreakout) {
      if (latest.isBullish) {
        bullishEvidence.add('Volume-backed bullish breakout');
      } else {
        bearishEvidence.add('Volume-backed bearish breakdown');
      }
    }

    // 9. Check high-risk environment / liquidity / conflicting evidence
    if (volLiq.isIlliquid || eventRisk.hasHighOrCriticalEvent || volLiq.hasGapRisk) {
      final reasons = <String>[
        if (volLiq.isIlliquid) 'Liquidity constraint flagged',
        if (eventRisk.hasHighOrCriticalEvent) 'High/Critical imported event near window',
        if (volLiq.hasGapRisk) 'Elevated gap risk (>1.5x ATR)',
      ];
      return DecisionReport(
        instrumentSymbol: symbol,
        outcome: DecisionOutcome.highRiskEnvironment,
        timeframe: timeframe,
        generatedAtUtc: now,
        sourceDataTimestampUtc: latest.timestampUtc,
        evidenceSummary:
            'High-risk environment: ${reasons.join('; ')}. Sample size=${quant.sampleCount}.',
        supportingIndicators: bullishEvidence,
        contradictingIndicators: bearishEvidence,
        estimatedProbability: calibratedProbability,
        entryCondition: 'Stand aside until event/liquidity risk normalizes.',
        invalidationCondition: 'N/A',
        stopLossMethodology: 'ATR(14) = ${atr?.toStringAsFixed(2) ?? '—'}',
        targetMethodology: 'N/A',
        dataQualityStatus: 'VALID_HIGH_RISK',
        modelVersion: currentModelVersion,
        reasonForNoTrade: reasons.join('; '),
      );
    }

    final bullCount = bullishEvidence.length;
    final bearCount = bearishEvidence.length;

    if (bullCount >= 2 && bearCount >= 2 && (bullCount - bearCount).abs() <= 1) {
      return DecisionReport(
        instrumentSymbol: symbol,
        outcome: DecisionOutcome.conflictingEvidence,
        timeframe: timeframe,
        generatedAtUtc: now,
        sourceDataTimestampUtc: latest.timestampUtc,
        evidenceSummary:
            'Conflicting evidence ($bullCount bullish vs $bearCount bearish signals). Sample size=${quant.sampleCount}.',
        supportingIndicators: bullishEvidence,
        contradictingIndicators: bearishEvidence,
        estimatedProbability: calibratedProbability,
        entryCondition: 'No clear edge; wait for structural alignment.',
        invalidationCondition: 'N/A',
        stopLossMethodology: 'ATR(14) = ${atr?.toStringAsFixed(2) ?? '—'}',
        targetMethodology: 'N/A',
        dataQualityStatus: 'VALID',
        modelVersion: currentModelVersion,
        reasonForNoTrade: 'Conflicting bullish and bearish evidence.',
      );
    }

    if (bullCount < 3 && bearCount < 3) {
      return DecisionReport(
        instrumentSymbol: symbol,
        outcome: DecisionOutcome.noTrade,
        timeframe: timeframe,
        generatedAtUtc: now,
        sourceDataTimestampUtc: latest.timestampUtc,
        evidenceSummary:
            'Insufficient confluence ($bullCount bullish, $bearCount bearish). Selective threshold requires >=3 aligned signals.',
        supportingIndicators: bullCount >= bearCount ? bullishEvidence : bearishEvidence,
        contradictingIndicators: bullCount >= bearCount ? bearishEvidence : bullishEvidence,
        estimatedProbability: calibratedProbability,
        entryCondition: 'Wait for stronger multi-factor confluence.',
        invalidationCondition: 'N/A',
        stopLossMethodology: 'ATR(14) = ${atr?.toStringAsFixed(2) ?? '—'}',
        targetMethodology: 'N/A',
        dataQualityStatus: 'VALID',
        modelVersion: currentModelVersion,
        reasonForNoTrade: 'Insufficient signal confluence.',
      );
    }

    final isBullish = bullCount > bearCount;
    final slDist = (atr != null && atr > 0) ? atr * 1.5 : latest.close * 0.01;
    final targetDist = slDist * 2.0;
    final slLevel = isBullish ? latest.close - slDist : latest.close + slDist;
    final targetLevel = isBullish ? latest.close + targetDist : latest.close - targetDist;

    final outcome = (isBullish ? bearCount == 0 : bullCount == 0)
        ? (isBullish ? DecisionOutcome.bullishBias : DecisionOutcome.bearishBias)
        : DecisionOutcome.conditionalSetup;

    return DecisionReport(
      instrumentSymbol: symbol,
      outcome: outcome,
      timeframe: timeframe,
      generatedAtUtc: now,
      sourceDataTimestampUtc: latest.timestampUtc,
      evidenceSummary:
          '${outcome.label}: ${isBullish ? bullCount : bearCount} supporting vs ${isBullish ? bearCount : bullCount} contradicting signals. Historical sample count=${quant.sampleCount}.',
      supportingIndicators: isBullish ? bullishEvidence : bearishEvidence,
      contradictingIndicators: isBullish ? bearishEvidence : bullishEvidence,
      estimatedProbability: calibratedProbability,
      riskRewardEstimate: 2.0,
      entryCondition: isBullish
          ? 'Price holds above ${slLevel.toStringAsFixed(2)} with volume confirmation.'
          : 'Price holds below ${slLevel.toStringAsFixed(2)} with volume confirmation.',
      invalidationCondition: isBullish
          ? 'Close below ${slLevel.toStringAsFixed(2)}'
          : 'Close above ${slLevel.toStringAsFixed(2)}',
      stopLossMethodology: '1.5x ATR(14) from close (${slLevel.toStringAsFixed(2)})',
      targetMethodology: '2.0R objective (${targetLevel.toStringAsFixed(2)})',
      dataQualityStatus: 'VALID',
      modelVersion: currentModelVersion,
    );
  }
}
