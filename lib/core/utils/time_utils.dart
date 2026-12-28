import '../../app/configuration/app_config.dart';

/// Utilities for normalizing timestamps to UTC while preserving IST display
/// and Indian market session boundaries (09:15 - 15:30 IST).
class TimeUtils {
  const TimeUtils._();

  /// Converts a UTC [DateTime] to IST wall-clock [DateTime] (marked UTC internally
  /// so hour/minute getters reflect IST regardless of device local timezone).
  static DateTime toIstWallClock(DateTime utcTime) {
    final normalized = utcTime.toUtc();
    return normalized.add(AppConfig.istOffset);
  }

  /// Parses an ISO-8601 or common Indian date/time string into a UTC [DateTime].
  /// If the string has no timezone offset, [assumeIst] treats it as IST (+05:30).
  static DateTime? parseToUtc(String raw, {bool assumeIst = true}) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return null;

    final hasExplicitTz = trimmed.endsWith('Z') ||
        RegExp(r'[+-]\d{2}:?\d{2}$').hasMatch(trimmed);

    final normalized = trimmed.contains(' ') && !trimmed.contains('T')
        ? trimmed.replaceFirst(' ', 'T')
        : trimmed;

    final parsed = DateTime.tryParse(normalized);
    if (parsed != null) {
      if (hasExplicitTz) {
        return parsed.toUtc();
      }
      if (assumeIst) {
        // Reinterpret wall-clock fields as IST and subtract +05:30 to get UTC.
        return DateTime.utc(
          parsed.year,
          parsed.month,
          parsed.day,
          parsed.hour,
          parsed.minute,
          parsed.second,
          parsed.millisecond,
        ).subtract(AppConfig.istOffset);
      }
      return parsed.toUtc();
    }

    // Handle DD-MM-YYYY or DD/MM/YYYY with optional HH:mm[:ss]
    final dmy = RegExp(
      r'^(\d{2})[-/](\d{2})[-/](\d{4})(?:\s+(\d{2}):(\d{2})(?::(\d{2}))?)?$',
    ).firstMatch(trimmed);
    if (dmy != null) {
      final day = int.parse(dmy.group(1)!);
      final month = int.parse(dmy.group(2)!);
      final year = int.parse(dmy.group(3)!);
      final hour = dmy.group(4) != null ? int.parse(dmy.group(4)!) : 0;
      final minute = dmy.group(5) != null ? int.parse(dmy.group(5)!) : 0;
      final second = dmy.group(6) != null ? int.parse(dmy.group(6)!) : 0;
      final wall = DateTime.utc(year, month, day, hour, minute, second);
      return assumeIst ? wall.subtract(AppConfig.istOffset) : wall;
    }

    return null;
  }

  /// Checks whether [utcTime] falls within standard NSE/BSE trading hours
  /// (Mon-Fri, 09:15 to 15:30 IST inclusive).
  static bool isWithinIndianMarketSession(DateTime utcTime) {
    final ist = toIstWallClock(utcTime);
    if (ist.weekday == DateTime.saturday || ist.weekday == DateTime.sunday) {
      return false;
    }
    final minutesOfDay = ist.hour * 60 + ist.minute;
    const openMinutes =
        AppConfig.marketOpenHourIst * 60 + AppConfig.marketOpenMinuteIst;
    const closeMinutes =
        AppConfig.marketCloseHourIst * 60 + AppConfig.marketCloseMinuteIst;
    return minutesOfDay >= openMinutes && minutesOfDay <= closeMinutes;
  }

  /// Formats a duration as a concise human-readable age (e.g. "12m ago", "3d ago").
  static String formatAge(Duration age) {
    if (age.isNegative) return 'in future';
    if (age.inMinutes < 1) return '${age.inSeconds}s ago';
    if (age.inHours < 1) return '${age.inMinutes}m ago';
    if (age.inDays < 1) return '${age.inHours}h ago';
    return '${age.inDays}d ago';
  }
}
