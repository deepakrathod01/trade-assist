import 'package:drift/drift.dart';

/// 14. Paper trading positions
@TableIndex(name: 'idx_paper_pos_status', columns: {#status, #openedAtUtc})
class PaperTradingPositions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get instrumentSymbol => text()();
  TextColumn get exchangeCode => text()();
  TextColumn get side => text()(); // LONG, SHORT
  RealColumn get quantity => real()();
  RealColumn get entryPrice => real()();
  RealColumn get stopLoss => real().nullable()();
  RealColumn get targetPrice => real().nullable()();
  RealColumn get exitPrice => real().nullable()();
  RealColumn get totalCharges => real().withDefault(const Constant(0.0))();
  RealColumn get realizedPnl => real().nullable()();
  TextColumn get status => text()(); // OPEN, CLOSED
  IntColumn get openedAtUtc => integer()();
  IntColumn get closedAtUtc => integer().nullable()();
  TextColumn get notes => text().nullable()();
}

/// 15. Paper trading orders
class PaperTradingOrders extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get positionId => integer()
      .nullable()
      .references(PaperTradingPositions, #id, onDelete: KeyAction.setNull)();
  TextColumn get instrumentSymbol => text()();
  TextColumn get side => text()(); // BUY, SELL
  TextColumn get orderType => text()(); // MARKET_SIM, LIMIT_SIM, SL_SIM
  RealColumn get quantity => real()();
  RealColumn get price => real()();
  RealColumn get charges => real().withDefault(const Constant(0.0))();
  TextColumn get status => text()(); // FILLED_SIM, CANCELLED_SIM
  IntColumn get createdAtUtc => integer()();
}

/// 16. Trading journal
class TradingJournal extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get positionId => integer()
      .nullable()
      .references(PaperTradingPositions, #id, onDelete: KeyAction.setNull)();
  TextColumn get title => text()();
  TextColumn get setupType => text()();
  TextColumn get notes => text()();
  TextColumn get emotionsOrDiscipline => text().nullable()();
  IntColumn get createdAtUtc => integer()();
}

/// 17. Backtesting results
class BacktestingResults extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get strategyName => text()();
  TextColumn get instrumentSymbol => text()();
  TextColumn get timeframe => text()();
  IntColumn get startTimestampUtc => integer()();
  IntColumn get endTimestampUtc => integer()();
  BoolColumn get isWalkForward => boolean().withDefault(const Constant(false))();
  IntColumn get totalTrades => integer()();
  IntColumn get winningTrades => integer()();
  IntColumn get losingTrades => integer()();
  RealColumn get winRate => real()();
  RealColumn get netReturnPct => real()();
  RealColumn get grossReturnPct => real()();
  RealColumn get profitFactor => real().nullable()();
  RealColumn get expectancy => real().nullable()();
  RealColumn get maxDrawdownPct => real()();
  RealColumn get sharpeRatio => real().nullable()();
  RealColumn get sortinoRatio => real().nullable()();
  TextColumn get equityCurveJson => text()();
  TextColumn get parametersJson => text()();
  IntColumn get executedAtUtc => integer()();
}

/// 18. Risk configurations (including configurable Indian charges)
class RiskConfigurations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().unique()();
  RealColumn get accountCapital => real()();
  RealColumn get maxRiskPerTradePct => real()();
  RealColumn get maxDailyLossPct => real()();
  RealColumn get maxDrawdownPct => real()();
  IntColumn get maxConsecutiveLosses => integer()();
  RealColumn get brokeragePerOrder => real()();
  RealColumn get sttPct => real()();
  RealColumn get exchangeTxnPct => real()();
  RealColumn get sebiTurnoverPct => real()();
  RealColumn get stampDutyPct => real()();
  RealColumn get gstPct => real()();
  RealColumn get defaultSlippagePct => real()();
  BoolColumn get isActive => boolean().withDefault(const Constant(false))();
  IntColumn get updatedAtUtc => integer()();
}

/// 19. Import history
class ImportHistory extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fileName => text()();
  TextColumn get fileFormat => text()(); // CSV, JSON
  TextColumn get datasetType => text()(); // OHLCV, OPTIONS_CHAIN, INSTRUMENTS, EVENTS, APP_EXPORT
  TextColumn get fileSha256 => text()();
  IntColumn get recordsDetected => integer()();
  IntColumn get recordsAccepted => integer()();
  IntColumn get recordsRejected => integer()();
  IntColumn get duplicateRecords => integer()();
  IntColumn get rangeStartUtc => integer().nullable()();
  IntColumn get rangeEndUtc => integer().nullable()();
  TextColumn get status => text()(); // COMPLETED, PARTIAL, FAILED
  IntColumn get importedAtUtc => integer()();
}

/// 20. Data quality reports
class DataQualityReports extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get importBatchId =>
      integer().references(ImportHistory, #id, onDelete: KeyAction.cascade)();
  IntColumn get missingValuesCount => integer()();
  IntColumn get outOfOrderCount => integer()();
  IntColumn get invalidOhlcCount => integer()();
  TextColumn get instrumentCoverageJson => text()();
  TextColumn get warningsJson => text()();
  IntColumn get createdAtUtc => integer()();
}

/// 21. News headlines fetched directly from supported public feeds (no full article copying)
@TableIndex(name: 'idx_news_pub_ts', columns: {#publicationTimestampUtc})
class NewsHeadlines extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get headline => text()();
  TextColumn get source => text()();
  IntColumn get publicationTimestampUtc => integer()();
  TextColumn get url => text().unique()();
  TextColumn get category => text()();
  TextColumn get relatedInstruments => text()();
  IntColumn get importedAtUtc => integer()();
  TextColumn get providerId => text()();
}

/// 22. Corporate announcements
@TableIndex(name: 'idx_corp_ann_sym_ts', columns: {#symbol, #publicationTimestampUtc})
class CorporateAnnouncements extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get symbol => text()();
  TextColumn get exchangeCode => text()();
  TextColumn get source => text()();
  IntColumn get publicationTimestampUtc => integer()();
  TextColumn get url => text()();
  TextColumn get category => text()();
  IntColumn get importedAtUtc => integer()();
  TextColumn get providerId => text()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {symbol, title, publicationTimestampUtc},
      ];
}

/// 23. Incremental sync checkpoints by provider, category, and instrument
class SyncCheckpoints extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get providerId => text()();
  TextColumn get dataCategory => text()(); // CANDLES, QUOTES, OPTIONS, NEWS, ECONOMIC, ANNOUNCEMENTS
  TextColumn get instrumentSymbol => text()(); // '' for global feeds
  IntColumn get lastSyncedTimestampUtc => integer().nullable()();
  TextColumn get lastSyncStatus => text()(); // SUCCESS, PARTIAL, FAILED
  IntColumn get downloadedCount => integer().withDefault(const Constant(0))();
  IntColumn get skippedCount => integer().withDefault(const Constant(0))();
  IntColumn get rejectedCount => integer().withDefault(const Constant(0))();
  TextColumn get errorMessage => text().nullable()();
  IntColumn get updatedAtUtc => integer()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {providerId, dataCategory, instrumentSymbol},
      ];
}
