import 'dart:math' as math;
import '../../core/utils/time_utils.dart';
import '../../models/market/market_models.dart';

class MacdPoint {
  const MacdPoint({this.macd, this.signal, this.histogram});
  final double? macd;
  final double? signal;
  final double? histogram;
}

class BollingerPoint {
  const BollingerPoint({this.upper, this.middle, this.lower, this.bandwidth});
  final double? upper;
  final double? middle;
  final double? lower;
  final double? bandwidth;
}

class AdxPoint {
  const AdxPoint({this.adx, this.plusDi, this.minusDi});
  final double? adx;
  final double? plusDi;
  final double? minusDi;
}

class StochasticPoint {
  const StochasticPoint({this.k, this.d});
  final double? k;
  final double? d;
}

class SupertrendPoint {
  const SupertrendPoint({this.value, this.isBullish});
  final double? value;
  final bool? isBullish;
}

class DonchianPoint {
  const DonchianPoint({this.upper, this.middle, this.lower});
  final double? upper;
  final double? middle;
  final double? lower;
}

/// Pure, look-ahead-bias-free technical analysis engine.
/// Every element at index `i` depends strictly on candles `0..i`.
class TechnicalIndicators {
  const TechnicalIndicators._();

  static List<double?> sma(List<double> values, int period) {
    if (period <= 0 || values.isEmpty) return List.filled(values.length, null);
    final out = List<double?>.filled(values.length, null);
    var sum = 0.0;
    for (var i = 0; i < values.length; i++) {
      sum += values[i];
      if (i >= period) {
        sum -= values[i - period];
      }
      if (i >= period - 1) {
        out[i] = sum / period;
      }
    }
    return out;
  }

  static List<double?> ema(List<double> values, int period) {
    if (period <= 0 || values.length < period) {
      return List.filled(values.length, null);
    }
    final out = List<double?>.filled(values.length, null);
    final k = 2.0 / (period + 1);
    var sum = 0.0;
    for (var i = 0; i < period; i++) {
      sum += values[i];
    }
    var prev = sum / period;
    out[period - 1] = prev;
    for (var i = period; i < values.length; i++) {
      prev = (values[i] - prev) * k + prev;
      out[i] = prev;
    }
    return out;
  }

  /// Wilder's RSI.
  static List<double?> rsi(List<double> closes, {int period = 14}) {
    if (period <= 0 || closes.length <= period) {
      return List.filled(closes.length, null);
    }
    final out = List<double?>.filled(closes.length, null);
    var gainSum = 0.0;
    var lossSum = 0.0;
    for (var i = 1; i <= period; i++) {
      final diff = closes[i] - closes[i - 1];
      if (diff >= 0) {
        gainSum += diff;
      } else {
        lossSum += -diff;
      }
    }
    var avgGain = gainSum / period;
    var avgLoss = lossSum / period;
    out[period] = avgLoss == 0 ? 100.0 : 100.0 - (100.0 / (1.0 + avgGain / avgLoss));

    for (var i = period + 1; i < closes.length; i++) {
      final diff = closes[i] - closes[i - 1];
      final gain = diff > 0 ? diff : 0.0;
      final loss = diff < 0 ? -diff : 0.0;
      avgGain = ((avgGain * (period - 1)) + gain) / period;
      avgLoss = ((avgLoss * (period - 1)) + loss) / period;
      out[i] = avgLoss == 0 ? 100.0 : 100.0 - (100.0 / (1.0 + avgGain / avgLoss));
    }
    return out;
  }

  static List<MacdPoint> macd(
    List<double> closes, {
    int fastPeriod = 12,
    int slowPeriod = 26,
    int signalPeriod = 9,
  }) {
    final fast = ema(closes, fastPeriod);
    final slow = ema(closes, slowPeriod);
    final macdLine = List<double?>.filled(closes.length, null);
    final validMacdValues = <double>[];
    final validIndices = <int>[];

    for (var i = 0; i < closes.length; i++) {
      if (fast[i] != null && slow[i] != null) {
        final val = fast[i]! - slow[i]!;
        macdLine[i] = val;
        validMacdValues.add(val);
        validIndices.add(i);
      }
    }

    final signalOnValid = ema(validMacdValues, signalPeriod);
    final out = List<MacdPoint>.generate(
      closes.length,
      (i) => MacdPoint(macd: macdLine[i]),
    );

    for (var j = 0; j < validIndices.length; j++) {
      final idx = validIndices[j];
      final sig = signalOnValid[j];
      final m = macdLine[idx];
      out[idx] = MacdPoint(
        macd: m,
        signal: sig,
        histogram: (m != null && sig != null) ? m - sig : null,
      );
    }
    return out;
  }

  static List<double?> rollingStdDev(List<double> values, {int period = 20}) {
    if (period <= 1 || values.length < period) {
      return List.filled(values.length, null);
    }
    final means = sma(values, period);
    final out = List<double?>.filled(values.length, null);
    for (var i = period - 1; i < values.length; i++) {
      final mean = means[i]!;
      var sqSum = 0.0;
      for (var j = i - period + 1; j <= i; j++) {
        final d = values[j] - mean;
        sqSum += d * d;
      }
      out[i] = math.sqrt(sqSum / period);
    }
    return out;
  }

  static List<BollingerPoint> bollingerBands(
    List<double> closes, {
    int period = 20,
    double stdDevMultiplier = 2.0,
  }) {
    final mid = sma(closes, period);
    final sd = rollingStdDev(closes, period: period);
    return List<BollingerPoint>.generate(closes.length, (i) {
      final m = mid[i];
      final s = sd[i];
      if (m == null || s == null) return const BollingerPoint();
      final upper = m + stdDevMultiplier * s;
      final lower = m - stdDevMultiplier * s;
      final bw = m > 0 ? (upper - lower) / m : null;
      return BollingerPoint(
        upper: upper,
        middle: m,
        lower: lower,
        bandwidth: bw,
      );
    });
  }

  static List<double?> atr(List<CandleModel> candles, {int period = 14}) {
    if (period <= 0 || candles.length <= period) {
      return List.filled(candles.length, null);
    }
    final tr = List<double>.filled(candles.length, 0.0);
    tr[0] = candles[0].high - candles[0].low;
    for (var i = 1; i < candles.length; i++) {
      final prevClose = candles[i - 1].close;
      final hl = candles[i].high - candles[i].low;
      final hc = (candles[i].high - prevClose).abs();
      final lc = (candles[i].low - prevClose).abs();
      tr[i] = math.max(hl, math.max(hc, lc));
    }

    final out = List<double?>.filled(candles.length, null);
    var sum = 0.0;
    for (var i = 1; i <= period; i++) {
      sum += tr[i];
    }
    var prevAtr = sum / period;
    out[period] = prevAtr;
    for (var i = period + 1; i < candles.length; i++) {
      prevAtr = ((prevAtr * (period - 1)) + tr[i]) / period;
      out[i] = prevAtr;
    }
    return out;
  }

  static List<AdxPoint> adx(List<CandleModel> candles, {int period = 14}) {
    if (period <= 0 || candles.length < period * 2) {
      return List.filled(candles.length, const AdxPoint());
    }
    final out = List<AdxPoint>.filled(candles.length, const AdxPoint());
    final tr = List<double>.filled(candles.length, 0.0);
    final plusDm = List<double>.filled(candles.length, 0.0);
    final minusDm = List<double>.filled(candles.length, 0.0);

    for (var i = 1; i < candles.length; i++) {
      final upMove = candles[i].high - candles[i - 1].high;
      final downMove = candles[i - 1].low - candles[i].low;
      plusDm[i] = (upMove > downMove && upMove > 0) ? upMove : 0.0;
      minusDm[i] = (downMove > upMove && downMove > 0) ? downMove : 0.0;

      final prevClose = candles[i - 1].close;
      tr[i] = math.max(
        candles[i].high - candles[i].low,
        math.max(
          (candles[i].high - prevClose).abs(),
          (candles[i].low - prevClose).abs(),
        ),
      );
    }

    var smoothTr = 0.0;
    var smoothPlus = 0.0;
    var smoothMinus = 0.0;
    for (var i = 1; i <= period; i++) {
      smoothTr += tr[i];
      smoothPlus += plusDm[i];
      smoothMinus += minusDm[i];
    }

    final dxList = List<double?>.filled(candles.length, null);
    for (var i = period; i < candles.length; i++) {
      if (i > period) {
        smoothTr = smoothTr - (smoothTr / period) + tr[i];
        smoothPlus = smoothPlus - (smoothPlus / period) + plusDm[i];
        smoothMinus = smoothMinus - (smoothMinus / period) + minusDm[i];
      }
      final pdi = smoothTr > 0 ? (smoothPlus / smoothTr) * 100.0 : 0.0;
      final mdi = smoothTr > 0 ? (smoothMinus / smoothTr) * 100.0 : 0.0;
      final diSum = pdi + mdi;
      final dx = diSum > 0 ? ((pdi - mdi).abs() / diSum) * 100.0 : 0.0;
      dxList[i] = dx;
      out[i] = AdxPoint(plusDi: pdi, minusDi: mdi);
    }

    final firstAdxIdx = period * 2 - 1;
    var dxSum = 0.0;
    for (var i = period; i <= firstAdxIdx; i++) {
      dxSum += dxList[i] ?? 0.0;
    }
    var prevAdx = dxSum / period;
    out[firstAdxIdx] = AdxPoint(
      adx: prevAdx,
      plusDi: out[firstAdxIdx].plusDi,
      minusDi: out[firstAdxIdx].minusDi,
    );

    for (var i = firstAdxIdx + 1; i < candles.length; i++) {
      prevAdx = ((prevAdx * (period - 1)) + (dxList[i] ?? 0.0)) / period;
      out[i] = AdxPoint(
        adx: prevAdx,
        plusDi: out[i].plusDi,
        minusDi: out[i].minusDi,
      );
    }

    return out;
  }

  /// Session-aware VWAP (resets at each new IST calendar day).
  static List<double?> vwap(List<CandleModel> candles, {bool resetDailyIst = true}) {
    final out = List<double?>.filled(candles.length, null);
    var cumPv = 0.0;
    var cumVol = 0.0;
    int? currentDayKey;

    for (var i = 0; i < candles.length; i++) {
      final c = candles[i];
      if (resetDailyIst) {
        final ist = TimeUtils.toIstWallClock(c.timestampUtc);
        final dayKey = ist.year * 10000 + ist.month * 100 + ist.day;
        if (currentDayKey != dayKey) {
          cumPv = 0.0;
          cumVol = 0.0;
          currentDayKey = dayKey;
        }
      }
      final typicalPrice = (c.high + c.low + c.close) / 3.0;
      cumPv += typicalPrice * c.volume;
      cumVol += c.volume;
      out[i] = cumVol > 0 ? cumPv / cumVol : null;
    }
    return out;
  }

  static List<StochasticPoint> stochastic(
    List<CandleModel> candles, {
    int kPeriod = 14,
    int dPeriod = 3,
  }) {
    final kValues = List<double?>.filled(candles.length, null);
    for (var i = kPeriod - 1; i < candles.length; i++) {
      var highest = candles[i].high;
      var lowest = candles[i].low;
      for (var j = i - kPeriod + 1; j <= i; j++) {
        if (candles[j].high > highest) highest = candles[j].high;
        if (candles[j].low < lowest) lowest = candles[j].low;
      }
      final denom = highest - lowest;
      kValues[i] = denom > 0 ? ((candles[i].close - lowest) / denom) * 100.0 : 50.0;
    }

    final validK = <double>[];
    final validIdx = <int>[];
    for (var i = 0; i < kValues.length; i++) {
      if (kValues[i] != null) {
        validK.add(kValues[i]!);
        validIdx.add(i);
      }
    }
    final dOnValid = sma(validK, dPeriod);
    final out = List<StochasticPoint>.generate(
      candles.length,
      (i) => StochasticPoint(k: kValues[i]),
    );
    for (var j = 0; j < validIdx.length; j++) {
      final idx = validIdx[j];
      out[idx] = StochasticPoint(k: kValues[idx], d: dOnValid[j]);
    }
    return out;
  }

  static List<SupertrendPoint> supertrend(
    List<CandleModel> candles, {
    int period = 10,
    double multiplier = 3.0,
  }) {
    final atrValues = atr(candles, period: period);
    final out = List<SupertrendPoint>.filled(candles.length, const SupertrendPoint());
    if (candles.length <= period) return out;

    double? finalUpper;
    double? finalLower;
    var isBullish = true;

    for (var i = period; i < candles.length; i++) {
      final a = atrValues[i];
      if (a == null) continue;
      final hl2 = (candles[i].high + candles[i].low) / 2.0;
      final basicUpper = hl2 + multiplier * a;
      final basicLower = hl2 - multiplier * a;

      if (finalUpper == null || finalLower == null) {
        finalUpper = basicUpper;
        finalLower = basicLower;
        isBullish = candles[i].close >= hl2;
        out[i] = SupertrendPoint(
          value: isBullish ? finalLower : finalUpper,
          isBullish: isBullish,
        );
        continue;
      }

      final prevClose = candles[i - 1].close;
      finalUpper = (basicUpper < finalUpper || prevClose > finalUpper)
          ? basicUpper
          : finalUpper;
      finalLower = (basicLower > finalLower || prevClose < finalLower)
          ? basicLower
          : finalLower;

      if (isBullish && candles[i].close < finalLower) {
        isBullish = false;
      } else if (!isBullish && candles[i].close > finalUpper) {
        isBullish = true;
      }

      out[i] = SupertrendPoint(
        value: isBullish ? finalLower : finalUpper,
        isBullish: isBullish,
      );
    }
    return out;
  }

  static List<DonchianPoint> donchianChannels(
    List<CandleModel> candles, {
    int period = 20,
  }) {
    final out = List<DonchianPoint>.filled(candles.length, const DonchianPoint());
    if (period <= 0 || candles.length < period) return out;
    for (var i = period - 1; i < candles.length; i++) {
      var upper = candles[i].high;
      var lower = candles[i].low;
      for (var j = i - period + 1; j <= i; j++) {
        if (candles[j].high > upper) upper = candles[j].high;
        if (candles[j].low < lower) lower = candles[j].low;
      }
      out[i] = DonchianPoint(
        upper: upper,
        middle: (upper + lower) / 2.0,
        lower: lower,
      );
    }
    return out;
  }

  static List<double?> relativeVolume(List<CandleModel> candles, {int period = 20}) {
    final vols = candles.map((c) => c.volume).toList();
    final avgVol = sma(vols, period);
    return List<double?>.generate(candles.length, (i) {
      final avg = avgVol[i];
      if (avg == null || avg <= 0) return null;
      return candles[i].volume / avg;
    });
  }

  static List<double?> rateOfChange(List<double> closes, {int period = 12}) {
    final out = List<double?>.filled(closes.length, null);
    if (period <= 0) return out;
    for (var i = period; i < closes.length; i++) {
      final prev = closes[i - period];
      if (prev != 0) {
        out[i] = ((closes[i] - prev) / prev) * 100.0;
      }
    }
    return out;
  }

  /// Annualized historical volatility (%) from log returns.
  static List<double?> historicalVolatility(
    List<double> closes, {
    int period = 20,
    int tradingPeriodsPerYear = 252,
  }) {
    final out = List<double?>.filled(closes.length, null);
    if (period <= 1 || closes.length <= period) return out;

    final logReturns = List<double?>.filled(closes.length, null);
    for (var i = 1; i < closes.length; i++) {
      if (closes[i] > 0 && closes[i - 1] > 0) {
        logReturns[i] = math.log(closes[i] / closes[i - 1]);
      }
    }

    for (var i = period; i < closes.length; i++) {
      final window = <double>[];
      for (var j = i - period + 1; j <= i; j++) {
        final lr = logReturns[j];
        if (lr != null) window.add(lr);
      }
      if (window.length < period) continue;
      final mean = window.reduce((a, b) => a + b) / window.length;
      var sq = 0.0;
      for (final r in window) {
        final d = r - mean;
        sq += d * d;
      }
      final stdev = math.sqrt(sq / (window.length - 1));
      out[i] = stdev * math.sqrt(tradingPeriodsPerYear) * 100.0;
    }
    return out;
  }
}
