import '../../app/configuration/app_config.dart';
import '../../core/utils/time_utils.dart';
import '../../models/market/market_models.dart';

/// Aggregates lower-timeframe candles into higher timeframes respecting
/// Indian market session boundaries (09:15 IST anchor for intraday bars).
///
/// Never fabricates candles for missing intervals.
class CandleAggregator {
  const CandleAggregator._();

  /// Aggregates [sourceCandles] (assumed sorted ascending) into [targetTimeframe].
  /// Returns empty list if [sourceCandles] is empty or target <= source timeframe.
  static List<CandleModel> aggregate({
    required List<CandleModel> sourceCandles,
    required Timeframe targetTimeframe,
  }) {
    if (sourceCandles.isEmpty) return const [];
    final sourceTf = sourceCandles.first.timeframe;
    if (targetTimeframe.duration < sourceTf.duration) {
      return const [];
    }
    if (targetTimeframe == sourceTf) {
      return List.unmodifiable(sourceCandles);
    }

    final sorted = List<CandleModel>.from(sourceCandles)
      ..sort((a, b) => a.timestampUtc.compareTo(b.timestampUtc));

    final buckets = <int, List<CandleModel>>{};
    for (final c in sorted) {
      final bucketUtcMs = _bucketStartUtcMs(c.timestampUtc, targetTimeframe);
      buckets.putIfAbsent(bucketUtcMs, () => []).add(c);
    }

    final sortedKeys = buckets.keys.toList()..sort();
    final result = <CandleModel>[];

    for (final keyMs in sortedKeys) {
      final group = buckets[keyMs]!;
      final first = group.first;
      final last = group.last;

      var high = first.high;
      var low = first.low;
      var volume = 0.0;

      for (final c in group) {
        if (c.high > high) high = c.high;
        if (c.low < low) low = c.low;
        volume += c.volume;
      }

      result.add(
        CandleModel(
          instrumentId: first.instrumentId,
          timeframe: targetTimeframe,
          timestampUtc: DateTime.fromMillisecondsSinceEpoch(keyMs, isUtc: true),
          sourceTimezone: first.sourceTimezone,
          open: first.open,
          high: high,
          low: low,
          close: last.close,
          volume: volume,
          openInterest: last.openInterest,
        ),
      );
    }

    return result;
  }

  static int _bucketStartUtcMs(DateTime utcTime, Timeframe tf) {
    final ist = TimeUtils.toIstWallClock(utcTime);

    if (tf == Timeframe.d1) {
      final dayStartIst = DateTime.utc(ist.year, ist.month, ist.day, 9, 15);
      return dayStartIst.subtract(AppConfig.istOffset).millisecondsSinceEpoch;
    }

    if (tf == Timeframe.w1) {
      final monday = ist.subtract(Duration(days: ist.weekday - DateTime.monday));
      final weekStartIst =
          DateTime.utc(monday.year, monday.month, monday.day, 9, 15);
      return weekStartIst.subtract(AppConfig.istOffset).millisecondsSinceEpoch;
    }

    // Intraday timeframes anchored at 09:15 IST
    final sessionOpenIst = DateTime.utc(ist.year, ist.month, ist.day, 9, 15);
    final diffMinutes = ist.difference(sessionOpenIst).inMinutes;
    final tfMinutes = tf.duration.inMinutes;
    final bucketIndex =
        diffMinutes >= 0 ? (diffMinutes ~/ tfMinutes) : ((diffMinutes - tfMinutes + 1) ~/ tfMinutes);
    final bucketIst =
        sessionOpenIst.add(Duration(minutes: bucketIndex * tfMinutes));
    return bucketIst.subtract(AppConfig.istOffset).millisecondsSinceEpoch;
  }
}
