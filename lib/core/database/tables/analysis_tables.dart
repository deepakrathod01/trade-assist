import 'package:drift/drift.dart';
import 'market_tables.dart';

/// 7. Calculated indicators cache
@TableIndex(name: 'idx_calc_ind_lookup', columns: {#instrumentId, #timeframe, #indicatorName, #sourceTimestampUtc})
class CalculatedIndicators extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get instrumentId => integer().references(Instruments, #id, onDelete: KeyAction.cascade)();
  TextColumn get timeframe => text()();
  TextColumn get indicatorName => text()();
  TextColumn get parametersJson => text()();
  IntColumn get sourceTimestampUtc => integer()();
  RealColumn get value => real().nullable()();
  TextColumn get secondaryValuesJson => text().nullable()();
  IntColumn get calculatedAtUtc => integer()();
}

/// 8. Detected patterns (candlestick & chart patterns with context)
@TableIndex(name: 'idx_patterns_inst_tf_ts', columns: {#instrumentId, #timeframe, #sourceTimestampUtc})
class DetectedPatterns extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get instrumentId => integer().references(Instruments, #id, onDelete: KeyAction.cascade)();
  TextColumn get timeframe => text()();
  IntColumn get sourceTimestampUtc => integer()();
  TextColumn get patternName => text()();
  TextColumn get direction => text()(); // BULLISH, BEARISH, NEUTRAL
  TextColumn get detectionRule => text()();
  TextColumn get contextJson => text()();
  RealColumn get historicalWinRate => real().nullable()();
  IntColumn get historicalSampleCount => integer().nullable()();
  IntColumn get detectedAtUtc => integer()();
}

/// 9. Market structure observations
@TableIndex(name: 'idx_structure_inst_tf_ts', columns: {#instrumentId, #timeframe, #sourceTimestampUtc})
class MarketStructureObservations extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get instrumentId => integer().references(Instruments, #id, onDelete: KeyAction.cascade)();
  TextColumn get timeframe => text()();
  IntColumn get sourceTimestampUtc => integer()();
  TextColumn get structureType => text()(); // HH, HL, LH, LL, BOS, CHOCH, FVG, SR, SD_ZONE
  TextColumn get direction => text()();
  RealColumn get priceLevel => real()();
  RealColumn get priceLevelHigh => real().nullable()();
  RealColumn get priceLevelLow => real().nullable()();
  TextColumn get detectionRule => text()();
  TextColumn get evidence => text()();
  TextColumn get invalidationCondition => text()();
  TextColumn get confidenceMethodology => text()();
  IntColumn get detectedAtUtc => integer()();
}

/// 10. Events (manual or imported macro/corporate/geopolitical events)
@TableIndex(name: 'idx_events_ts', columns: {#eventTimestampUtc, #category})
class Events extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get category => text()();
  TextColumn get source => text()();
  IntColumn get publicationTimestampUtc => integer()();
  IntColumn get eventTimestampUtc => integer()();
  IntColumn get importedAtUtc => integer()();
  TextColumn get affectedInstruments => text()(); // comma-separated symbols
  TextColumn get severity => text()(); // LOW, MEDIUM, HIGH, CRITICAL
  TextColumn get description => text()();
  TextColumn get verificationStatus => text()(); // UNVERIFIED, USER_VERIFIED, OFFICIAL_SOURCE
  TextColumn get impactHypothesis => text()();
}

/// 11. Model configurations (ONNX or statistical rule versions)
class ModelConfigurations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get modelName => text()();
  TextColumn get modelVersion => text()();
  TextColumn get modelType => text()(); // STATISTICAL, ONNX
  TextColumn get inputSchemaJson => text()();
  TextColumn get filePath => text().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  IntColumn get registeredAtUtc => integer()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {modelName, modelVersion},
      ];
}

/// 12. Model predictions (immutable prediction ledger entries)
@TableIndex(name: 'idx_predictions_inst_ts', columns: {#instrumentSymbol, #generatedAtUtc})
class ModelPredictions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get predictionUuid => text().unique()();
  TextColumn get instrumentSymbol => text()();
  TextColumn get timeframe => text()();
  TextColumn get direction => text()(); // BULLISH_BIAS, BEARISH_BIAS, CONDITIONAL_SETUP, NO_TRADE, etc.
  IntColumn get generatedAtUtc => integer()();
  IntColumn get sourceDataTimestampUtc => integer()();
  TextColumn get marketSnapshotRef => text()();
  TextColumn get featureSnapshotJson => text()();
  TextColumn get modelVersion => text()();
  TextColumn get predictionHorizon => text()();
  RealColumn get estimatedProbability => real().nullable()();
  TextColumn get entryCondition => text()();
  TextColumn get invalidationCondition => text()();
  TextColumn get expectedOutcome => text()();
  TextColumn get decisionSummaryJson => text()();
}

/// 13. Prediction outcomes (evaluated against actual future candles)
class PredictionOutcomes extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get predictionId =>
      integer().references(ModelPredictions, #id, onDelete: KeyAction.cascade).unique()();
  TextColumn get actualOutcome => text()(); // HIT_TARGET, HIT_INVALIDATION, EXPIRED_NEUTRAL, INCONCLUSIVE
  RealColumn get realizedReturnPct => real().nullable()();
  RealColumn get brierScore => real().nullable()();
  TextColumn get marketRegimeAtEval => text().nullable()();
  IntColumn get evaluatedAtUtc => integer()();
  TextColumn get notes => text().nullable()();
}
