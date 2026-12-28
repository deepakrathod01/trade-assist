import '../../models/events/event_models.dart';
import '../../models/market/market_models.dart';
import '../../models/options/options_models.dart';
import '../decision/central_decision_engine.dart';
import '../indicators/technical_indicators.dart';
import '../options/options_chain_engine.dart';
import '../patterns/adaptive_pattern_learner.dart';
import '../patterns/candlestick_engine.dart';

enum HoldingHorizon {
  intradayToday('Intraday (Today · Exit before 15:15 IST)'),
  overnightTomorrow('Overnight / Tomorrow (BTST/STBT)'),
  standAside('Stand Aside (No Trade)');

  const HoldingHorizon(this.label);
  final String label;
}

class OptionTradeSuggestion {
  const OptionTradeSuggestion({
    required this.symbol,
    required this.shouldTrade,
    required this.headline,
    this.recommendedOption,
    this.optionType,
    this.strike,
    this.spotEntry,
    this.spotStopLoss,
    this.spotTarget1,
    this.spotTarget2,
    this.spotSlPoints,
    this.spotT1Points,
    this.spotT2Points,
    this.entryPremium,
    this.stopLossPremium,
    this.stopLossPoints,
    this.target1Premium,
    this.target1Points,
    this.target2Premium,
    this.target2Points,
    this.riskRewardRatio,
    required this.holdingHorizon,
    required this.marketBehavior,
    required this.reasoning,
    required this.learnedPatternSummary,
    this.noTradeReason,
  });

  final String symbol;
  final bool shouldTrade;
  final String headline;
  final String? recommendedOption; // e.g. "NIFTY 24000 CE"
  final OptionType? optionType;
  final double? strike;
  final double? spotEntry;
  final double? spotStopLoss;
  final double? spotTarget1;
  final double? spotTarget2;
  final double? spotSlPoints;
  final double? spotT1Points;
  final double? spotT2Points;
  final double? entryPremium;
  final double? stopLossPremium;
  final double? stopLossPoints;
  final double? target1Premium;
  final double? target1Points;
  final double? target2Premium;
  final double? target2Points;
  final double? riskRewardRatio;
  final HoldingHorizon holdingHorizon;
  final String marketBehavior;
  final List<String> reasoning;
  final String learnedPatternSummary;
  final String? noTradeReason;
}

/// Synthesizes Central Decision Engine, Options Chain, Adaptive Candlestick
/// Learning, and News/Event risk into an actionable Options Trade Plan
/// (Strike, Entry, SL in points, Targets in points, and Holding Horizon).
class OptionsTradeAdvisor {
  const OptionsTradeAdvisor._();

  static OptionTradeSuggestion advise({
    required String symbol,
    required Timeframe timeframe,
    required List<CandleModel> candles,
    OptionsSnapshotModel? optionsSnapshot,
    List<MarketEventModel> events = const [],
    DateTime? referenceUtc,
  }) {
    final now = (referenceUtc ?? DateTime.now()).toUtc();
    final behavior = AdaptivePatternLearner.describeMarketBehavior(candles);
    final learnedStats = AdaptivePatternLearner.learnFromHistory(candles);
    final recentPatterns = CandlestickEngine.detect(candles);

    final patternSummary = recentPatterns.isNotEmpty
        ? 'Latest candle: ${recentPatterns.last.pattern.label} (${recentPatterns.last.bias})'
        : 'No major reversal candle on latest bar';

    final decision = CentralDecisionEngine.evaluate(
      symbol: symbol,
      timeframe: timeframe,
      candles: candles,
      optionsAnalysis: optionsSnapshot != null
          ? OptionsChainEngine.analyze(optionsSnapshot, referenceUtc: now)
          : null,
      events: events,
      referenceUtc: now,
    );

    if (decision.outcome == DecisionOutcome.insufficientData ||
        decision.outcome == DecisionOutcome.noTrade ||
        decision.outcome == DecisionOutcome.conflictingEvidence ||
        decision.outcome == DecisionOutcome.highRiskEnvironment) {
      return OptionTradeSuggestion(
        symbol: symbol,
        shouldTrade: false,
        headline: 'NO TRADE — ${decision.outcome.label}',
        holdingHorizon: HoldingHorizon.standAside,
        marketBehavior: behavior,
        reasoning: [
          ...decision.supportingIndicators,
          ...decision.contradictingIndicators,
        ],
        learnedPatternSummary: patternSummary,
        noTradeReason: decision.reasonForNoTrade ?? decision.evidenceSummary,
      );
    }

    final isBullish =
        decision.outcome == DecisionOutcome.bullishBias ||
        (decision.outcome == DecisionOutcome.conditionalSetup &&
            decision.entryCondition.contains('above'));
    final desiredType = isBullish ? OptionType.ce : OptionType.pe;

    // Determine holding horizon: Intraday Today vs Overnight/Tomorrow
    // Only suggest Overnight/Tomorrow on 1h/1d timeframes with strong bias & no high-risk events
    final isStrongTrend =
        decision.outcome == DecisionOutcome.bullishBias ||
        decision.outcome == DecisionOutcome.bearishBias;
    final allowOvernight =
        isStrongTrend &&
        (timeframe == Timeframe.h1 || timeframe == Timeframe.d1);
    final horizon = allowOvernight
        ? HoldingHorizon.overnightTomorrow
        : HoldingHorizon.intradayToday;

    // Pick best liquid strike from optionsSnapshot (ATM or 1-step ITM)
    OptionsContractModel? chosenContract;
    if (optionsSnapshot != null && optionsSnapshot.contracts.isNotEmpty) {
      final analysis = OptionsChainEngine.analyze(
        optionsSnapshot,
        referenceUtc: now,
      );
      if (!analysis.isStale) {
        final candidates = optionsSnapshot.contracts
            .where((c) => c.optionType == desiredType && (c.lastPrice ?? 0) > 0)
            .toList();
        if (candidates.isNotEmpty) {
          final spot = optionsSnapshot.underlyingSpot ?? candles.last.close;
          candidates.sort(
            (a, b) =>
                (a.strike - spot).abs().compareTo((b.strike - spot).abs()),
          );
          // Prefer liquid contract among top 3 nearest ATM strikes
          for (final c in candidates.take(3)) {
            final spreadPct = c.spreadPct;
            if (spreadPct == null || spreadPct <= 2.5) {
              chosenContract = c;
              break;
            }
          }
          chosenContract ??= candidates.first;
        }
      }
    }

    final atr = TechnicalIndicators.atr(candles, period: 14).last;
    final spotClose = candles.last.close;
    final strikeStep = symbol.toUpperCase().contains('BANK') ? 100.0 : 50.0;
    final atmStrike = (spotClose / strikeStep).round() * strikeStep;
    final chosenStrike = chosenContract?.strike ?? atmStrike;

    final spotSlPts = (atr != null && atr > 0) ? atr * 1.2 : spotClose * 0.004;
    final spotT1Pts = spotSlPts * 1.5;
    final spotT2Pts = spotSlPts * 2.5;
    final spotSl = isBullish ? spotClose - spotSlPts : spotClose + spotSlPts;
    final spotT1 = isBullish ? spotClose + spotT1Pts : spotClose - spotT1Pts;
    final spotT2 = isBullish ? spotClose + spotT2Pts : spotClose - spotT2Pts;

    // Compute SL and Targets in option premium points when option price is available
    final double? entry = chosenContract?.lastPrice;
    double? slPoints;
    double? t1Points;
    double? t2Points;
    double? slPrem;
    double? t1Prem;
    double? t2Prem;

    if (entry != null && entry > 0) {
      final atrMove = (atr != null && atr > 0) ? atr * 0.65 : entry * 0.22;
      slPoints = atrMove.clamp(entry * 0.15, entry * 0.30);
      t1Points = slPoints * 1.5;
      t2Points = slPoints * 2.5;
      slPrem = (entry - slPoints).clamp(0.05, entry);
      t1Prem = entry + t1Points;
      t2Prem = entry + t2Points;
    }

    final strikeLabel =
        '${symbol.toUpperCase()} ${chosenStrike.toStringAsFixed(0)} ${desiredType.code}';

    final reasoning = <String>[
      ...decision.supportingIndicators,
      if (learnedStats.isNotEmpty)
        'Learned top setup: ${learnedStats.first.pattern.label} (${learnedStats.first.winRatePct.toStringAsFixed(0)}% win rate over n=${learnedStats.first.sampleCount} historical bars)',
    ];

    return OptionTradeSuggestion(
      symbol: symbol.toUpperCase(),
      shouldTrade: true,
      headline: 'BUY $strikeLabel (${isBullish ? 'CALL' : 'PUT'})',
      recommendedOption: strikeLabel,
      optionType: desiredType,
      strike: chosenStrike,
      spotEntry: spotClose,
      spotStopLoss: spotSl,
      spotTarget1: spotT1,
      spotTarget2: spotT2,
      spotSlPoints: spotSlPts,
      spotT1Points: spotT1Pts,
      spotT2Points: spotT2Pts,
      entryPremium: entry,
      stopLossPremium: slPrem,
      stopLossPoints: slPoints,
      target1Premium: t1Prem,
      target1Points: t1Points,
      target2Premium: t2Prem,
      target2Points: t2Points,
      riskRewardRatio: 2.0,
      holdingHorizon: horizon,
      marketBehavior: behavior,
      reasoning: reasoning,
      learnedPatternSummary: patternSummary,
    );
  }
}
