import '../../models/options/options_models.dart';
import 'black_scholes.dart';

enum StrikeMoneyness { itm, atm, otm }

class StrikeAnalysis {
  const StrikeAnalysis({
    required this.strike,
    this.ce,
    this.pe,
    this.ceMoneyness,
    this.peMoneyness,
    this.ceComputedGreeks,
    this.peComputedGreeks,
  });

  final double strike;
  final OptionsContractModel? ce;
  final OptionsContractModel? pe;
  final StrikeMoneyness? ceMoneyness;
  final StrikeMoneyness? peMoneyness;
  final GreeksModel? ceComputedGreeks;
  final GreeksModel? peComputedGreeks;
}

class OptionsChainAnalysis {
  const OptionsChainAnalysis({
    required this.snapshotTimestampUtc,
    required this.isStale,
    required this.stalenessNote,
    required this.totalCallOi,
    required this.totalPutOi,
    required this.totalCallVolume,
    required this.totalPutVolume,
    this.pcrOi,
    this.pcrVolume,
    this.atmStrike,
    this.possibleCallResistanceStrike,
    this.possiblePutSupportStrike,
    required this.strikes,
    required this.interpretations,
  });

  final DateTime snapshotTimestampUtc;
  final bool isStale;
  final String stalenessNote;
  final double? totalCallOi;
  final double? totalPutOi;
  final double? totalCallVolume;
  final double? totalPutVolume;
  final double? pcrOi;
  final double? pcrVolume;
  final double? atmStrike;
  final double? possibleCallResistanceStrike;
  final double? possiblePutSupportStrike;
  final List<StrikeAnalysis> strikes;
  final List<String> interpretations;
}

class OptionsChainEngine {
  const OptionsChainEngine._();

  static OptionsChainAnalysis analyze(
    OptionsSnapshotModel snapshot, {
    DateTime? referenceUtc,
    Duration staleThreshold = const Duration(minutes: 30),
  }) {
    final now = (referenceUtc ?? DateTime.now()).toUtc();
    final age = now.difference(snapshot.timestampUtc);
    final isStale = age > staleThreshold;
    final stalenessNote = isStale
        ? 'Snapshot is ${age.inMinutes}m old (exceeds ${staleThreshold.inMinutes}m threshold). Do not use for live directional signals.'
        : 'Snapshot age: ${age.inMinutes}m (within freshness threshold).';

    final byStrike = <double, ({OptionsContractModel? ce, OptionsContractModel? pe})>{};
    double? callOiSum;
    double? putOiSum;
    double? callVolSum;
    double? putVolSum;
    double? maxCallOi;
    double? maxCallStrike;
    double? maxPutOi;
    double? maxPutStrike;

    for (final c in snapshot.contracts) {
      final existing = byStrike[c.strike] ?? (ce: null, pe: null);
      if (c.optionType == OptionType.ce) {
        byStrike[c.strike] = (ce: c, pe: existing.pe);
        if (c.openInterest != null) {
          callOiSum = (callOiSum ?? 0.0) + c.openInterest!;
          if (maxCallOi == null || c.openInterest! > maxCallOi) {
            maxCallOi = c.openInterest!;
            maxCallStrike = c.strike;
          }
        }
        if (c.volume != null) {
          callVolSum = (callVolSum ?? 0.0) + c.volume!;
        }
      } else {
        byStrike[c.strike] = (ce: existing.ce, pe: c);
        if (c.openInterest != null) {
          putOiSum = (putOiSum ?? 0.0) + c.openInterest!;
          if (maxPutOi == null || c.openInterest! > maxPutOi) {
            maxPutOi = c.openInterest!;
            maxPutStrike = c.strike;
          }
        }
        if (c.volume != null) {
          putVolSum = (putVolSum ?? 0.0) + c.volume!;
        }
      }
    }

    final sortedStrikes = byStrike.keys.toList()..sort();
    double? atmStrike;
    final spot = snapshot.underlyingSpot;
    if (spot != null && sortedStrikes.isNotEmpty) {
      atmStrike = sortedStrikes.reduce(
        (a, b) => (a - spot).abs() <= (b - spot).abs() ? a : b,
      );
    }

    final tYears = snapshot.expiryUtc
            .difference(snapshot.timestampUtc)
            .inSeconds /
        (365.0 * 86400.0);

    final strikeRows = <StrikeAnalysis>[];
    for (final s in sortedStrikes) {
      final pair = byStrike[s]!;
      StrikeMoneyness? ceM;
      StrikeMoneyness? peM;
      if (atmStrike != null) {
        if (s == atmStrike) {
          ceM = StrikeMoneyness.atm;
          peM = StrikeMoneyness.atm;
        } else if (s < atmStrike) {
          ceM = StrikeMoneyness.itm;
          peM = StrikeMoneyness.otm;
        } else {
          ceM = StrikeMoneyness.otm;
          peM = StrikeMoneyness.itm;
        }
      }

      final ceGreeks = pair.ce == null
          ? null
          : (pair.ce!.greeks ??
              BlackScholes.computeGreeks(
                spot: spot,
                strike: s,
                timeToExpiryYears: tYears > 0 ? tYears : null,
                ivPercent: pair.ce!.impliedVolatility,
                optionType: OptionType.ce,
                riskFreeRate: snapshot.riskFreeRate ?? 0.065,
                dividendYield: snapshot.dividendYield ?? 0.0,
              ));

      final peGreeks = pair.pe == null
          ? null
          : (pair.pe!.greeks ??
              BlackScholes.computeGreeks(
                spot: spot,
                strike: s,
                timeToExpiryYears: tYears > 0 ? tYears : null,
                ivPercent: pair.pe!.impliedVolatility,
                optionType: OptionType.pe,
                riskFreeRate: snapshot.riskFreeRate ?? 0.065,
                dividendYield: snapshot.dividendYield ?? 0.0,
              ));

      strikeRows.add(
        StrikeAnalysis(
          strike: s,
          ce: pair.ce,
          pe: pair.pe,
          ceMoneyness: ceM,
          peMoneyness: peM,
          ceComputedGreeks: ceGreeks,
          peComputedGreeks: peGreeks,
        ),
      );
    }

    final pcrOi = (callOiSum != null && callOiSum > 0 && putOiSum != null)
        ? putOiSum / callOiSum
        : null;
    final pcrVol = (callVolSum != null && callVolSum > 0 && putVolSum != null)
        ? putVolSum / callVolSum
        : null;

    final interpretations = <String>[];
    if (maxCallStrike != null) {
      interpretations.add(
        'Interpretation: Highest Call OI observed at $maxCallStrike (possible resistance zone, not proof of institutional intent).',
      );
    }
    if (maxPutStrike != null) {
      interpretations.add(
        'Interpretation: Highest Put OI observed at $maxPutStrike (possible support zone, not proof of institutional intent).',
      );
    }
    if (pcrOi != null) {
      interpretations.add(
        'Observed OI PCR = ${pcrOi.toStringAsFixed(2)}.',
      );
    }

    return OptionsChainAnalysis(
      snapshotTimestampUtc: snapshot.timestampUtc,
      isStale: isStale,
      stalenessNote: stalenessNote,
      totalCallOi: callOiSum,
      totalPutOi: putOiSum,
      totalCallVolume: callVolSum,
      totalPutVolume: putVolSum,
      pcrOi: pcrOi,
      pcrVolume: pcrVol,
      atmStrike: atmStrike,
      possibleCallResistanceStrike: maxCallStrike,
      possiblePutSupportStrike: maxPutStrike,
      strikes: strikeRows,
      interpretations: interpretations,
    );
  }
}
