import 'dart:io';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trade_assist/core/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  group('AppDatabase (M3)', () {
    test('initializes all 20 tables with zero hardcoded market records', () async {
      final rows = await db
          .customSelect("SELECT name FROM sqlite_master WHERE type='table'")
          .get();
      final tableNames = rows.map((r) => r.read<String>('name')).toSet();

      const expectedTables = [
        'exchanges',
        'instruments',
        'historical_candles',
        'imported_market_snapshots',
        'options_chain_snapshots',
        'options_contracts',
        'calculated_indicators',
        'detected_patterns',
        'market_structure_observations',
        'events',
        'model_configurations',
        'model_predictions',
        'prediction_outcomes',
        'paper_trading_positions',
        'paper_trading_orders',
        'trading_journal',
        'backtesting_results',
        'risk_configurations',
        'import_history',
        'data_quality_reports',
      ];

      for (final table in expectedTables) {
        expect(tableNames, contains(table), reason: 'Missing table $table');
      }

      expect(await db.select(db.instruments).get(), isEmpty);
      expect(await db.select(db.historicalCandles).get(), isEmpty);
      expect(await db.select(db.optionsChainSnapshots).get(), isEmpty);
    });

    test('getOrCreateInstrument deduplicates by natural composite key', () async {
      final id1 = await db.getOrCreateInstrument(
        symbol: 'NIFTY',
        exchangeCode: 'NSE',
        instrumentType: 'INDEX',
      );
      final id2 = await db.getOrCreateInstrument(
        symbol: 'nifty ',
        exchangeCode: 'nse',
        instrumentType: 'index',
      );

      expect(id1, equals(id2));
      expect((await db.select(db.instruments).get()).length, 1);
    });

    test('queries candles in ascending timestamp order and cascades on delete', () async {
      final instId = await db.getOrCreateInstrument(
        symbol: 'BANKNIFTY',
        exchangeCode: 'NSE',
        instrumentType: 'INDEX',
      );

      await db.into(db.historicalCandles).insert(
            HistoricalCandlesCompanion.insert(
              instrumentId: instId,
              timeframe: '5m',
              sourceTimestampUtc: 2000,
              sourceTimezone: 'Asia/Kolkata',
              importedAtUtc: 5000,
              open: 51000,
              high: 51100,
              low: 50950,
              close: 51050,
              volume: 1200,
            ),
          );
      await db.into(db.historicalCandles).insert(
            HistoricalCandlesCompanion.insert(
              instrumentId: instId,
              timeframe: '5m',
              sourceTimestampUtc: 1000,
              sourceTimezone: 'Asia/Kolkata',
              importedAtUtc: 5000,
              open: 50900,
              high: 51020,
              low: 50880,
              close: 51000,
              volume: 950,
            ),
          );

      final candles = await db.getCandles(instrumentId: instId, timeframe: '5m');
      expect(candles.length, 2);
      expect(candles[0].sourceTimestampUtc, 1000);
      expect(candles[1].sourceTimestampUtc, 2000);
      expect(candles[0].openInterest, isNull);

      await db.deleteInstrumentDataset(instId);
      expect(await db.select(db.historicalCandles).get(), isEmpty);
    });

    test('deleteImportBatch removes only records from that batch', () async {
      final instId = await db.getOrCreateInstrument(
        symbol: 'RELIANCE',
        exchangeCode: 'NSE',
        instrumentType: 'EQUITY',
      );

      final batch1 = await db.into(db.importHistory).insert(
            ImportHistoryCompanion.insert(
              fileName: 'batch1.csv',
              fileFormat: 'CSV',
              datasetType: 'OHLCV',
              fileSha256: 'hash1',
              recordsDetected: 1,
              recordsAccepted: 1,
              recordsRejected: 0,
              duplicateRecords: 0,
              status: 'COMPLETED',
              importedAtUtc: 1000,
            ),
          );
      final batch2 = await db.into(db.importHistory).insert(
            ImportHistoryCompanion.insert(
              fileName: 'batch2.csv',
              fileFormat: 'CSV',
              datasetType: 'OHLCV',
              fileSha256: 'hash2',
              recordsDetected: 1,
              recordsAccepted: 1,
              recordsRejected: 0,
              duplicateRecords: 0,
              status: 'COMPLETED',
              importedAtUtc: 2000,
            ),
          );

      await db.into(db.historicalCandles).insert(
            HistoricalCandlesCompanion.insert(
              instrumentId: instId,
              timeframe: '1d',
              sourceTimestampUtc: 1000,
              sourceTimezone: 'Asia/Kolkata',
              importedAtUtc: 1000,
              importBatchId: Value(batch1),
              open: 1300,
              high: 1320,
              low: 1290,
              close: 1310,
              volume: 500000,
            ),
          );
      await db.into(db.historicalCandles).insert(
            HistoricalCandlesCompanion.insert(
              instrumentId: instId,
              timeframe: '1d',
              sourceTimestampUtc: 2000,
              sourceTimezone: 'Asia/Kolkata',
              importedAtUtc: 2000,
              importBatchId: Value(batch2),
              open: 1310,
              high: 1330,
              low: 1305,
              close: 1325,
              volume: 600000,
            ),
          );

      await db.deleteImportBatch(batch1);
      final remaining = await db.getCandles(instrumentId: instId, timeframe: '1d');
      expect(remaining.length, 1);
      expect(remaining.single.importBatchId, batch2);
    });

    test('isValidSqliteFile rejects non-sqlite files', () async {
      final tmpDir = await Directory.systemTemp.createTemp('ta_db_test_');
      try {
        final badFile = File('${tmpDir.path}/bad.sqlite');
        await badFile.writeAsString('not a sqlite database');
        expect(await AppDatabase.isValidSqliteFile(badFile), isFalse);
      } finally {
        await tmpDir.delete(recursive: true);
      }
    });
  });
}
