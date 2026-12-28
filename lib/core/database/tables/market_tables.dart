import 'package:drift/drift.dart';

/// 1. Exchanges (e.g., NSE, BSE, NFO, BFO)
class Exchanges extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get code => text().unique()();
  TextColumn get name => text()();
  TextColumn get timezone => text().withDefault(const Constant('Asia/Kolkata'))();
  TextColumn get currency => text().withDefault(const Constant('INR'))();
  IntColumn get createdAtUtc => integer()();
}

/// 2. Instruments (Indices, Equities, Futures, Options)
class Instruments extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get symbol => text()();
  TextColumn get exchangeCode => text()();
  TextColumn get instrumentType => text()(); // INDEX, EQUITY, FUTURES, OPTION
  TextColumn get underlyingSymbol => text().nullable()();
  IntColumn get lotSize => integer().nullable()();
  RealColumn get tickSize => real().nullable()();
  IntColumn get expiryUtc => integer().nullable()();
  RealColumn get strike => real().nullable()();
  TextColumn get optionType => text().nullable()(); // CE, PE
  BoolColumn get isWatchlisted => boolean().withDefault(const Constant(false))();
  IntColumn get importedAtUtc => integer()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {symbol, exchangeCode, instrumentType, expiryUtc, strike, optionType},
      ];
}

/// 3. Historical candles (OHLCV + optional OI)
@TableIndex(name: 'idx_candles_inst_tf_ts', columns: {#instrumentId, #timeframe, #sourceTimestampUtc})
class HistoricalCandles extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get instrumentId => integer().references(Instruments, #id, onDelete: KeyAction.cascade)();
  TextColumn get timeframe => text()(); // 1m, 3m, 5m, 15m, 30m, 1h, 1d, 1w
  IntColumn get sourceTimestampUtc => integer()();
  TextColumn get sourceTimezone => text()();
  IntColumn get importedAtUtc => integer()();
  IntColumn get importBatchId => integer().nullable()();
  TextColumn get providerId => text().nullable()();
  RealColumn get open => real()();
  RealColumn get high => real()();
  RealColumn get low => real()();
  RealColumn get close => real()();
  RealColumn get volume => real()();
  RealColumn get openInterest => real().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {instrumentId, timeframe, sourceTimestampUtc},
      ];
}

/// 4. Imported market snapshots
@TableIndex(name: 'idx_snapshots_inst_ts', columns: {#instrumentId, #sourceTimestampUtc})
class ImportedMarketSnapshots extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get instrumentId => integer().references(Instruments, #id, onDelete: KeyAction.cascade)();
  IntColumn get sourceTimestampUtc => integer()();
  TextColumn get sourceTimezone => text()();
  IntColumn get importedAtUtc => integer()();
  IntColumn get importBatchId => integer().nullable()();
  TextColumn get providerId => text().nullable()();
  RealColumn get lastPrice => real()();
  RealColumn get previousClose => real().nullable()();
  RealColumn get dayOpen => real().nullable()();
  RealColumn get dayHigh => real().nullable()();
  RealColumn get dayLow => real().nullable()();
  RealColumn get volume => real().nullable()();
  RealColumn get turnover => real().nullable()();
  RealColumn get openInterest => real().nullable()();
  RealColumn get bidPrice => real().nullable()();
  RealColumn get askPrice => real().nullable()();
  RealColumn get bidQty => real().nullable()();
  RealColumn get askQty => real().nullable()();
  TextColumn get bestFiveDepthJson => text().nullable()();
}

/// 5. Options-chain snapshots (header per underlying + snapshot timestamp + expiry)
@TableIndex(name: 'idx_opt_snap_under_ts', columns: {#underlyingSymbol, #sourceTimestampUtc})
class OptionsChainSnapshots extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get underlyingSymbol => text()();
  TextColumn get exchangeCode => text()();
  IntColumn get expiryUtc => integer()();
  IntColumn get sourceTimestampUtc => integer()();
  TextColumn get sourceTimezone => text()();
  IntColumn get importedAtUtc => integer()();
  IntColumn get importBatchId => integer().nullable()();
  TextColumn get providerId => text().nullable()();
  RealColumn get underlyingSpot => real().nullable()();
  RealColumn get riskFreeRate => real().nullable()();
  RealColumn get dividendYield => real().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {underlyingSymbol, exchangeCode, expiryUtc, sourceTimestampUtc},
      ];
}

/// 6. Options contracts (per-strike CE/PE rows inside an OptionsChainSnapshot)
@TableIndex(name: 'idx_opt_contracts_snap_strike', columns: {#snapshotId, #strike, #optionType})
class OptionsContracts extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get snapshotId =>
      integer().references(OptionsChainSnapshots, #id, onDelete: KeyAction.cascade)();
  RealColumn get strike => real()();
  TextColumn get optionType => text()(); // CE, PE
  RealColumn get lastPrice => real().nullable()();
  RealColumn get openInterest => real().nullable()();
  RealColumn get changeInOi => real().nullable()();
  RealColumn get volume => real().nullable()();
  RealColumn get impliedVolatility => real().nullable()();
  RealColumn get bid => real().nullable()();
  RealColumn get ask => real().nullable()();
  RealColumn get bidQty => real().nullable()();
  RealColumn get askQty => real().nullable()();
  RealColumn get delta => real().nullable()();
  RealColumn get gamma => real().nullable()();
  RealColumn get theta => real().nullable()();
  RealColumn get vega => real().nullable()();
  RealColumn get rho => real().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {snapshotId, strike, optionType},
      ];
}

/// 24. Angel One SmartAPI Instrument Master cache (no hardcoded tokens)
@TableIndex(name: 'idx_master_sym_exch', columns: {#symbol, #exchSeg})
@TableIndex(name: 'idx_master_opt_lookup', columns: {#name, #exchSeg, #instrumentType})
class InstrumentMaster extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get token => text()();
  TextColumn get symbol => text()();
  TextColumn get name => text()();
  TextColumn get expiry => text()();
  RealColumn get strike => real().nullable()();
  IntColumn get lotSize => integer().nullable()();
  TextColumn get instrumentType => text()();
  TextColumn get exchSeg => text()();
  RealColumn get tickSize => real().nullable()();
  IntColumn get updatedAtUtc => integer()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {token, exchSeg},
      ];
}
