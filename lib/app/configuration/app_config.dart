/// Application-wide static configuration for TradeAssist.
///
/// Strictly offline-first: no cloud endpoints, no telemetry, no remote keys.
class AppConfig {
  const AppConfig._();

  static const String appName = 'TradeAssist';
  static const String appSubtitle = 'Local Market Intelligence';
  static const String appVersion = '1.0.0';
  static const bool offlineOnly = true;

  /// Default Indian market timezone offset (+05:30 IST).
  static const Duration istOffset = Duration(hours: 5, minutes: 30);
  static const String defaultTimezone = 'Asia/Kolkata';

  /// Standard NSE/BSE cash & derivatives continuous session (IST).
  static const int marketOpenHourIst = 9;
  static const int marketOpenMinuteIst = 15;
  static const int marketCloseHourIst = 15;
  static const int marketCloseMinuteIst = 30;

  /// Default staleness thresholds.
  static const Duration defaultCandleStaleThreshold = Duration(days: 3);
  static const Duration defaultOptionsStaleThreshold = Duration(minutes: 30);
  static const Duration defaultEventAgeWarningThreshold = Duration(days: 7);

  /// Supported Indian exchanges.
  static const List<String> defaultExchanges = ['NSE', 'BSE', 'NFO', 'BFO'];
}
