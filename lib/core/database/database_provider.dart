import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_database.dart';

/// Provides the singleton local SQLite [AppDatabase] instance.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() {
    db.close();
  });
  return db;
});
