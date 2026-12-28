import 'dart:collection';
import 'package:flutter/foundation.dart';

enum LogLevel { debug, info, warning, error }

class LogEntry {
  const LogEntry({
    required this.timestampUtc,
    required this.level,
    required this.tag,
    required this.message,
  });

  final DateTime timestampUtc;
  final LogLevel level;
  final String tag;
  final String message;
}

/// Strictly local ring-buffer logger. Never transmits logs off-device.
class AppLogger {
  AppLogger({this.maxEntries = 500});

  final int maxEntries;
  final ListQueue<LogEntry> _entries = ListQueue<LogEntry>();

  List<LogEntry> get entries => List.unmodifiable(_entries);

  void log(LogLevel level, String tag, String message) {
    final entry = LogEntry(
      timestampUtc: DateTime.now().toUtc(),
      level: level,
      tag: tag,
      message: message,
    );
    if (_entries.length >= maxEntries) {
      _entries.removeFirst();
    }
    _entries.addLast(entry);
    if (kDebugMode) {
      debugPrint('[${level.name.toUpperCase()}][$tag] $message');
    }
  }

  void info(String tag, String message) => log(LogLevel.info, tag, message);
  void warn(String tag, String message) => log(LogLevel.warning, tag, message);
  void error(String tag, String message) => log(LogLevel.error, tag, message);

  void clear() => _entries.clear();
}
