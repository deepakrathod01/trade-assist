import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/analysis_tables.dart';
import 'tables/market_tables.dart';
import 'tables/trading_and_system_tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Exchanges,
    Instruments,
    HistoricalCandles,
    ImportedMarketSnapshots,
    OptionsChainSnapshots,
    OptionsContracts,
    CalculatedIndicators,
    DetectedPatterns,
    MarketStructureObservations,
    Events,
    ModelConfigurations,
    ModelPredictions,
    PredictionOutcomes,
    PaperTradingPositions,
    PaperTradingOrders,
    TradingJournal,
    BacktestingResults,
    RiskConfigurations,
    ImportHistory,
    DataQualityReports,
    NewsHeadlines,
    CorporateAnnouncements,
    SyncCheckpoints,
    InstrumentMaster,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  /// Constructor for unit and integration testing with an in-memory DB.
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },
        onUpgrade: (Migrator m, int from, int to) async {
          if (from < 2) {
            await m.addColumn(historicalCandles, historicalCandles.providerId);
            await m.addColumn(
              importedMarketSnapshots,
              importedMarketSnapshots.providerId,
            );
            await m.addColumn(
              optionsChainSnapshots,
              optionsChainSnapshots.providerId,
            );
            await m.createTable(newsHeadlines);
            await m.createTable(corporateAnnouncements);
            await m.createTable(syncCheckpoints);
          }
          if (from < 3) {
            await m.addColumn(
              importedMarketSnapshots,
              importedMarketSnapshots.bestFiveDepthJson,
            );
            await m.createTable(instrumentMaster);
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
          await customStatement('PRAGMA journal_mode = WAL');
        },
      );

  static LazyDatabase _openConnection() {
    return LazyDatabase(() async {
      final dbPath = await defaultDatabasePath();
      final file = File(dbPath);
      return NativeDatabase.createInBackground(file);
    });
  }

  static Future<String> defaultDatabasePath() async {
    final dir = await getApplicationDocumentsDirectory();
    return p.join(dir.path, 'trade_assist.sqlite');
  }

  /// Ensures an exchange row exists (e.g. NSE, BSE, NFO, BFO) when importing
  /// real data, without seeding fake market records.
  Future<void> ensureExchange(String code, {String? name}) async {
    final normalized = code.trim().toUpperCase();
    final existing = await (select(exchanges)
          ..where((e) => e.code.equals(normalized)))
        .getSingleOrNull();
    if (existing != null) return;
    await into(exchanges).insert(
      ExchangesCompanion.insert(
        code: normalized,
        name: name ?? normalized,
        createdAtUtc: DateTime.now().toUtc().millisecondsSinceEpoch,
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  /// Upserts or fetches an instrument by its natural composite key.
  Future<int> getOrCreateInstrument({
    required String symbol,
    required String exchangeCode,
    required String instrumentType,
    String? underlyingSymbol,
    int? lotSize,
    double? tickSize,
    int? expiryUtc,
    double? strike,
    String? optionType,
  }) async {
    final cleanSymbol = symbol.trim().toUpperCase();
    final cleanExchange = exchangeCode.trim().toUpperCase();
    final cleanType = instrumentType.trim().toUpperCase();

    await ensureExchange(cleanExchange);

    final query = select(instruments)
      ..where((t) {
        Expression<bool> expr = t.symbol.equals(cleanSymbol) &
            t.exchangeCode.equals(cleanExchange) &
            t.instrumentType.equals(cleanType);
        expr = expr &
            (expiryUtc == null
                ? t.expiryUtc.isNull()
                : t.expiryUtc.equals(expiryUtc));
        expr = expr &
            (strike == null ? t.strike.isNull() : t.strike.equals(strike));
        expr = expr &
            (optionType == null
                ? t.optionType.isNull()
                : t.optionType.equals(optionType));
        return expr;
      });

    final existing = await query.getSingleOrNull();
    if (existing != null) return existing.id;

    return into(instruments).insert(
      InstrumentsCompanion.insert(
        symbol: cleanSymbol,
        exchangeCode: cleanExchange,
        instrumentType: cleanType,
        underlyingSymbol: Value(underlyingSymbol?.trim().toUpperCase()),
        lotSize: Value(lotSize),
        tickSize: Value(tickSize),
        expiryUtc: Value(expiryUtc),
        strike: Value(strike),
        optionType: Value(optionType?.trim().toUpperCase()),
        importedAtUtc: DateTime.now().toUtc().millisecondsSinceEpoch,
      ),
    );
  }

  /// Queries historical candles for an instrument and timeframe ordered ascending.
  Future<List<HistoricalCandle>> getCandles({
    required int instrumentId,
    required String timeframe,
    int? startUtc,
    int? endUtc,
    int? limit,
  }) {
    final q = select(historicalCandles)
      ..where((c) {
        Expression<bool> expr = c.instrumentId.equals(instrumentId) &
            c.timeframe.equals(timeframe);
        if (startUtc != null) {
          expr = expr & c.sourceTimestampUtc.isBiggerOrEqualValue(startUtc);
        }
        if (endUtc != null) {
          expr = expr & c.sourceTimestampUtc.isSmallerOrEqualValue(endUtc);
        }
        return expr;
      })
      ..orderBy([(c) => OrderingTerm.asc(c.sourceTimestampUtc)]);
    if (limit != null) {
      q.limit(limit);
    }
    return q.get();
  }

  /// Deletes all data associated with a specific instrument (cascades to candles,
  /// snapshots, indicators, patterns, structure).
  Future<int> deleteInstrumentDataset(int instrumentId) {
    return (delete(instruments)..where((t) => t.id.equals(instrumentId))).go();
  }

  /// Deletes candles and snapshots belonging to a specific import batch.
  Future<void> deleteImportBatch(int batchId) async {
    await transaction(() async {
      await (delete(historicalCandles)
            ..where((c) => c.importBatchId.equals(batchId)))
          .go();
      await (delete(importedMarketSnapshots)
            ..where((s) => s.importBatchId.equals(batchId)))
          .go();
      await (delete(optionsChainSnapshots)
            ..where((s) => s.importBatchId.equals(batchId)))
          .go();
      await (delete(importHistory)..where((h) => h.id.equals(batchId))).go();
    });
  }

  /// Deletes all downloaded records belonging to [providerId].
  Future<void> deleteByProvider(String providerId) async {
    await transaction(() async {
      await (delete(historicalCandles)
            ..where((c) => c.providerId.equals(providerId)))
          .go();
      await (delete(importedMarketSnapshots)
            ..where((s) => s.providerId.equals(providerId)))
          .go();
      await (delete(optionsChainSnapshots)
            ..where((s) => s.providerId.equals(providerId)))
          .go();
      await (delete(newsHeadlines)
            ..where((n) => n.providerId.equals(providerId)))
          .go();
      await (delete(corporateAnnouncements)
            ..where((a) => a.providerId.equals(providerId)))
          .go();
      await (delete(syncCheckpoints)
            ..where((s) => s.providerId.equals(providerId)))
          .go();
    });
  }

  /// Deletes all records for a specific data category without touching settings.
  Future<void> deleteByCategory(String category) async {
    await transaction(() async {
      switch (category.toUpperCase()) {
        case 'CANDLES':
          await delete(historicalCandles).go();
        case 'QUOTES':
          await delete(importedMarketSnapshots).go();
        case 'OPTIONS':
          await delete(optionsContracts).go();
          await delete(optionsChainSnapshots).go();
        case 'NEWS':
          await delete(newsHeadlines).go();
        case 'ANNOUNCEMENTS':
          await delete(corporateAnnouncements).go();
        case 'EVENTS':
          await delete(events).go();
      }
    });
  }

  /// Deletes time-series records within [startUtcMs]..[endUtcMs] inclusive.
  Future<void> deleteByDateRange({
    required int startUtcMs,
    required int endUtcMs,
  }) async {
    await transaction(() async {
      await (delete(historicalCandles)
            ..where((c) =>
                c.sourceTimestampUtc.isBiggerOrEqualValue(startUtcMs) &
                c.sourceTimestampUtc.isSmallerOrEqualValue(endUtcMs)))
          .go();
      await (delete(importedMarketSnapshots)
            ..where((s) =>
                s.sourceTimestampUtc.isBiggerOrEqualValue(startUtcMs) &
                s.sourceTimestampUtc.isSmallerOrEqualValue(endUtcMs)))
          .go();
      await (delete(optionsChainSnapshots)
            ..where((s) =>
                s.sourceTimestampUtc.isBiggerOrEqualValue(startUtcMs) &
                s.sourceTimestampUtc.isSmallerOrEqualValue(endUtcMs)))
          .go();
      await (delete(newsHeadlines)
            ..where((n) =>
                n.publicationTimestampUtc.isBiggerOrEqualValue(startUtcMs) &
                n.publicationTimestampUtc.isSmallerOrEqualValue(endUtcMs)))
          .go();
    });
  }

  /// Looks up a SmartAPI symbol token from the locally cached InstrumentMaster.
  Future<InstrumentMasterData?> lookupMasterToken({
    required String symbol,
    required String exchSeg,
  }) async {
    final cleanSym = symbol.trim().toUpperCase();
    final cleanExch = exchSeg.trim().toUpperCase();

    final exact = await (select(instrumentMaster)
          ..where((t) => t.symbol.equals(cleanSym) & t.exchSeg.equals(cleanExch)))
        .getSingleOrNull();
    if (exact != null) return exact;

    if (cleanExch == 'NSE' && !cleanSym.endsWith('-EQ')) {
      final eq = await (select(instrumentMaster)
            ..where((t) =>
                t.symbol.equals('$cleanSym-EQ') & t.exchSeg.equals(cleanExch)))
          .getSingleOrNull();
      if (eq != null) return eq;
    }

    return (select(instrumentMaster)
          ..where((t) => t.name.equals(cleanSym) & t.exchSeg.equals(cleanExch))
          ..limit(1))
        .getSingleOrNull();
  }

  /// Discovers option contracts for an underlying from local InstrumentMaster.
  Future<List<InstrumentMasterData>> discoverOptionContracts({
    required String underlying,
    String exchSeg = 'NFO',
    String? expiryFilter,
  }) {
    final cleanUnder = underlying.trim().toUpperCase();
    final cleanExch = exchSeg.trim().toUpperCase();
    return (select(instrumentMaster)
          ..where((t) {
            Expression<bool> expr = t.name.equals(cleanUnder) &
                t.exchSeg.equals(cleanExch) &
                (t.instrumentType.equals('OPTIDX') |
                    t.instrumentType.equals('OPTSTK'));
            if (expiryFilter != null && expiryFilter.isNotEmpty) {
              expr = expr & t.expiry.equals(expiryFilter.trim().toUpperCase());
            }
            return expr;
          }))
        .get();
  }

  /// Clears all user-imported/downloaded datasets while preserving RiskConfigurations & settings.
  Future<void> deleteAllDatasets() async {
    await transaction(() async {
      await delete(predictionOutcomes).go();
      await delete(modelPredictions).go();
      await delete(paperTradingOrders).go();
      await delete(tradingJournal).go();
      await delete(paperTradingPositions).go();
      await delete(backtestingResults).go();
      await delete(calculatedIndicators).go();
      await delete(detectedPatterns).go();
      await delete(marketStructureObservations).go();
      await delete(optionsContracts).go();
      await delete(optionsChainSnapshots).go();
      await delete(importedMarketSnapshots).go();
      await delete(historicalCandles).go();
      await delete(instruments).go();
      await delete(events).go();
      await delete(newsHeadlines).go();
      await delete(corporateAnnouncements).go();
      await delete(syncCheckpoints).go();
      await delete(dataQualityReports).go();
      await delete(importHistory).go();
    });
  }

  /// Creates a consistent SQLite backup file after checkpointing the WAL.
  Future<File> backupDatabaseTo(String destinationPath) async {
    await customStatement('PRAGMA wal_checkpoint(TRUNCATE)');
    final srcPath = await defaultDatabasePath();
    final srcFile = File(srcPath);
    if (!await srcFile.exists()) {
      throw StateError('Database file does not exist at $srcPath');
    }
    return srcFile.copy(destinationPath);
  }

  /// Validates that [sourceFile] has a valid SQLite3 header before restoring.
  static Future<bool> isValidSqliteFile(File sourceFile) async {
    if (!await sourceFile.exists()) return false;
    final raf = await sourceFile.open();
    try {
      final header = await raf.read(16);
      const magic = 'SQLite format 3\x00';
      if (header.length < 16) return false;
      for (var i = 0; i < 16; i++) {
        if (header[i] != magic.codeUnitAt(i)) return false;
      }
      return true;
    } finally {
      await raf.close();
    }
  }
}
