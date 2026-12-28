import 'package:intl/intl.dart';
import '../../core/utils/time_utils.dart';

/// Formatters for Indian financial conventions (INR, Lakhs/Crores, IST).
///
/// Missing (`null`) values always render as `'—'`, never `'0'`.
class IndianFormatters {
  const IndianFormatters._();

  static final NumberFormat _inrFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 2,
  );

  static final NumberFormat _numberFormat = NumberFormat.decimalPattern('en_IN');

  static String price(double? value, {int decimals = 2}) {
    if (value == null || value.isNaN || value.isInfinite) return '—';
    return value.toStringAsFixed(decimals);
  }

  static String inr(double? value) {
    if (value == null || value.isNaN || value.isInfinite) return '—';
    return _inrFormat.format(value);
  }

  static String compactInr(double? value) {
    if (value == null || value.isNaN || value.isInfinite) return '—';
    final abs = value.abs();
    final sign = value < 0 ? '-' : '';
    if (abs >= 1e7) {
      return '$sign₹${(abs / 1e7).toStringAsFixed(2)} Cr';
    }
    if (abs >= 1e5) {
      return '$sign₹${(abs / 1e5).toStringAsFixed(2)} L';
    }
    return _inrFormat.format(value);
  }

  static String volume(num? value) {
    if (value == null) return '—';
    if (value is double && (value.isNaN || value.isInfinite)) return '—';
    final abs = value.abs();
    if (abs >= 1e7) return '${(value / 1e7).toStringAsFixed(2)} Cr';
    if (abs >= 1e5) return '${(value / 1e5).toStringAsFixed(2)} L';
    return _numberFormat.format(value.round());
  }

  static String percent(double? value, {int decimals = 2, bool signed = true}) {
    if (value == null || value.isNaN || value.isInfinite) return '—';
    final prefix = signed && value > 0 ? '+' : '';
    return '$prefix${value.toStringAsFixed(decimals)}%';
  }

  static String istDateTime(DateTime? utcTime) {
    if (utcTime == null) return '—';
    final ist = TimeUtils.toIstWallClock(utcTime);
    final y = ist.year.toString().padLeft(4, '0');
    final m = ist.month.toString().padLeft(2, '0');
    final d = ist.day.toString().padLeft(2, '0');
    final hh = ist.hour.toString().padLeft(2, '0');
    final mm = ist.minute.toString().padLeft(2, '0');
    return '$y-$m-$d $hh:$mm IST';
  }

  static String istDate(DateTime? utcTime) {
    if (utcTime == null) return '—';
    final ist = TimeUtils.toIstWallClock(utcTime);
    final y = ist.year.toString().padLeft(4, '0');
    final m = ist.month.toString().padLeft(2, '0');
    final d = ist.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }
}
