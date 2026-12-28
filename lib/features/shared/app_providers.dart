import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/database/database_provider.dart';
import '../../core/database/market_data_repository.dart';
import '../../core/providers/public_index_provider.dart';
import '../../models/events/event_models.dart';
import '../../models/market/market_models.dart';
import '../../models/options/options_models.dart';

final marketDataRepositoryProvider = Provider<MarketDataRepository>(
  (ref) => MarketDataRepository(ref.watch(appDatabaseProvider)),
);

final publicIndexProvider = Provider<PublicIndexProvider>(
  (ref) => PublicIndexProvider(ref.watch(appDatabaseProvider)),
);

final dataRefreshTickProvider = NotifierProvider<DataRefreshTick, int>(
  DataRefreshTick.new,
);

class DataRefreshTick extends Notifier<int> {
  @override
  int build() => 0;
  void bump() => state++;
}

final selectedIndexSymbolProvider =
    NotifierProvider<SelectedIndexSymbol, String>(SelectedIndexSymbol.new);

class SelectedIndexSymbol extends Notifier<String> {
  @override
  String build() => 'NIFTY';
  void select(String symbol) => state = symbol;
}

final selectedTimeframeProvider =
    NotifierProvider<SelectedTimeframe, Timeframe>(SelectedTimeframe.new);

class SelectedTimeframe extends Notifier<Timeframe> {
  @override
  Timeframe build() => Timeframe.m15;
  void select(Timeframe tf) => state = tf;
}

final instrumentsListProvider = FutureProvider<List<InstrumentModel>>((ref) async {
  ref.watch(dataRefreshTickProvider);
  return ref.watch(marketDataRepositoryProvider).getAllInstruments();
});

final activeInstrumentProvider = FutureProvider<InstrumentModel?>((ref) async {
  final list = await ref.watch(instrumentsListProvider.future);
  if (list.isEmpty) return null;
  final selectedSymbol = ref.watch(selectedIndexSymbolProvider);
  for (final item in list) {
    if (item.symbol == selectedSymbol) return item;
  }
  return list.first;
});

final activeCandlesProvider = FutureProvider<List<CandleModel>>((ref) async {
  final inst = await ref.watch(activeInstrumentProvider.future);
  if (inst == null || inst.id == null) return const [];
  final tf = ref.watch(selectedTimeframeProvider);
  return ref.watch(marketDataRepositoryProvider).loadCandles(
        instrumentId: inst.id!,
        timeframe: tf,
      );
});

final latestOptionsSnapshotProvider =
    FutureProvider<OptionsSnapshotModel?>((ref) async {
  ref.watch(dataRefreshTickProvider);
  final db = ref.watch(appDatabaseProvider);
  final inst = await ref.watch(activeInstrumentProvider.future);
  final snaps = await (db.select(db.optionsChainSnapshots)
        ..orderBy([(s) => OrderingTerm.desc(s.sourceTimestampUtc)]))
      .get();
  if (snaps.isEmpty) return null;

  final targetSymbol = inst?.underlyingSymbol ?? inst?.symbol;
  final snap = targetSymbol != null
      ? snaps.firstWhere(
          (s) => s.underlyingSymbol == targetSymbol,
          orElse: () => snaps.first,
        )
      : snaps.first;

  final contracts = await (db.select(db.optionsContracts)
        ..where((c) => c.snapshotId.equals(snap.id)))
      .get();

  return OptionsSnapshotModel(
    id: snap.id,
    underlyingSymbol: snap.underlyingSymbol,
    exchangeCode: snap.exchangeCode,
    expiryUtc: DateTime.fromMillisecondsSinceEpoch(snap.expiryUtc, isUtc: true),
    timestampUtc:
        DateTime.fromMillisecondsSinceEpoch(snap.sourceTimestampUtc, isUtc: true),
    sourceTimezone: snap.sourceTimezone,
    underlyingSpot: snap.underlyingSpot,
    riskFreeRate: snap.riskFreeRate,
    dividendYield: snap.dividendYield,
    contracts: contracts
        .map(
          (c) => OptionsContractModel(
            strike: c.strike,
            optionType: OptionType.fromCode(c.optionType) ?? OptionType.ce,
            lastPrice: c.lastPrice,
            openInterest: c.openInterest,
            changeInOi: c.changeInOi,
            volume: c.volume,
            impliedVolatility: c.impliedVolatility,
            bid: c.bid,
            ask: c.ask,
            bidQty: c.bidQty,
            askQty: c.askQty,
          ),
        )
        .toList(),
  );
});

final eventsListProvider = FutureProvider<List<MarketEventModel>>((ref) async {
  ref.watch(dataRefreshTickProvider);
  final db = ref.watch(appDatabaseProvider);
  final rows = await (db.select(db.events)
        ..orderBy([(e) => OrderingTerm.desc(e.eventTimestampUtc)]))
      .get();
  return rows
      .map(
        (e) => MarketEventModel(
          id: e.id,
          title: e.title,
          category: EventCategory.fromCode(e.category),
          source: e.source,
          publicationTimestampUtc: DateTime.fromMillisecondsSinceEpoch(
            e.publicationTimestampUtc,
            isUtc: true,
          ),
          eventTimestampUtc: DateTime.fromMillisecondsSinceEpoch(
            e.eventTimestampUtc,
            isUtc: true,
          ),
          importedAtUtc:
              DateTime.fromMillisecondsSinceEpoch(e.importedAtUtc, isUtc: true),
          affectedInstruments: e.affectedInstruments
              .split(',')
              .map((s) => s.trim())
              .where((s) => s.isNotEmpty)
              .toList(),
          severity: EventSeverity.fromCode(e.severity),
          description: e.description,
          verificationStatus: e.verificationStatus,
          impactHypothesis: e.impactHypothesis,
        ),
      )
      .toList();
});
