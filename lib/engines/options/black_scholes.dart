import 'dart:math' as math;
import '../../models/options/options_models.dart';

/// Black-Scholes-Merton European option pricing and Greeks calculator.
///
/// Assumptions:
/// - European exercise (valid for NSE/BSE index options like NIFTY, BANKNIFTY, FINNIFTY).
/// - Constant risk-free rate `r` (annualized continuously compounded, default 0.065).
/// - Constant dividend yield `q` (default 0.0).
/// - `ivPercent` is annualized implied volatility in % (e.g. 14.5 for 14.5%).
/// - Never invents Greeks when required inputs are missing or non-positive.
class BlackScholes {
  const BlackScholes._();

  static const double _invSqrt2Pi = 0.3989422804014327;

  static double _normPdf(double x) => _invSqrt2Pi * math.exp(-0.5 * x * x);

  /// Abramowitz & Stegun 7.1.26 standard normal CDF approximation (max error ~1.5e-7).
  static double _normCdf(double x) {
    final sign = x < 0 ? -1.0 : 1.0;
    final absX = x.abs() / math.sqrt2;
    const p = 0.3275911;
    const a1 = 0.254829592;
    const a2 = -0.284496736;
    const a3 = 1.421413741;
    const a4 = -1.453152027;
    const a5 = 1.061405429;
    final t = 1.0 / (1.0 + p * absX);
    final y = 1.0 -
        (((((a5 * t + a4) * t) + a3) * t + a2) * t + a1) *
            t *
            math.exp(-absX * absX);
    return 0.5 * (1.0 + sign * y);
  }

  /// Computes Greeks for a single contract. Returns `null` if any required input
  /// (`spot`, `strike`, `timeToExpiryYears`, `ivPercent`) is missing or <= 0.
  static GreeksModel? computeGreeks({
    required double? spot,
    required double? strike,
    required double? timeToExpiryYears,
    required double? ivPercent,
    required OptionType optionType,
    double riskFreeRate = 0.065,
    double dividendYield = 0.0,
  }) {
    if (spot == null ||
        strike == null ||
        timeToExpiryYears == null ||
        ivPercent == null) {
      return null;
    }
    if (spot <= 0 ||
        strike <= 0 ||
        timeToExpiryYears <= 0 ||
        ivPercent <= 0) {
      return null;
    }

    final sigma = ivPercent / 100.0;
    final t = timeToExpiryYears;
    final sqrtT = math.sqrt(t);
    final d1 = (math.log(spot / strike) +
            (riskFreeRate - dividendYield + 0.5 * sigma * sigma) * t) /
        (sigma * sqrtT);
    final d2 = d1 - sigma * sqrtT;

    final expQt = math.exp(-dividendYield * t);
    final expRt = math.exp(-riskFreeRate * t);
    final pdfD1 = _normPdf(d1);

    final double delta;
    final double thetaAnnual;
    final double rhoAnnual;

    if (optionType == OptionType.ce) {
      delta = expQt * _normCdf(d1);
      thetaAnnual = -(spot * expQt * pdfD1 * sigma) / (2.0 * sqrtT) -
          riskFreeRate * strike * expRt * _normCdf(d2) +
          dividendYield * spot * expQt * _normCdf(d1);
      rhoAnnual = strike * t * expRt * _normCdf(d2);
    } else {
      delta = expQt * (_normCdf(d1) - 1.0);
      thetaAnnual = -(spot * expQt * pdfD1 * sigma) / (2.0 * sqrtT) +
          riskFreeRate * strike * expRt * _normCdf(-d2) -
          dividendYield * spot * expQt * _normCdf(-d1);
      rhoAnnual = -strike * t * expRt * _normCdf(-d2);
    }

    final gamma = (expQt * pdfD1) / (spot * sigma * sqrtT);
    // Vega per 1% change in IV
    final vega = (spot * expQt * pdfD1 * sqrtT) / 100.0;
    // Theta per calendar day
    final thetaPerDay = thetaAnnual / 365.0;
    // Rho per 1% change in interest rate
    final rhoPerPct = rhoAnnual / 100.0;

    return GreeksModel(
      delta: delta,
      gamma: gamma,
      theta: thetaPerDay,
      vega: vega,
      rho: rhoPerPct,
    );
  }
}
