import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_theme.dart';
import '../../core/providers/public_index_provider.dart';
import '../../engines/options/options_trade_advisor.dart';
import '../../models/market/market_models.dart';
import '../../shared/formatters/indian_formatters.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/data_freshness_badge.dart';
import '../../shared/widgets/metric_row.dart';
import '../../shared/widgets/section_card.dart';
import '../shared/app_providers.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  bool _syncing = false;
  String? _syncError;

  @override
  void initState() {
    super.initState();
    Future.microtask(_syncActiveIndex);
  }

  Future<void> _syncActiveIndex() async {
    if (_syncing) return;
    setState(() {
      _syncing = true;
      _syncError = null;
    });
    try {
      final symbol = ref.read(selectedIndexSymbolProvider);
      final tf = ref.read(selectedTimeframeProvider);
      final idxDef = kIndianIndices.firstWhere(
        (i) => i.symbol == symbol,
        orElse: () => kIndianIndices.first,
      );
      await ref.read(publicIndexProvider).syncIndex(
            index: idxDef,
            timeframe: tf,
          );
      ref.read(dataRefreshTickProvider.notifier).bump();
    } catch (e) {
      if (mounted) {
        setState(() => _syncError = 'Offline or feed error: $e');
      }
    } finally {
      if (mounted) setState(() => _syncing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final selectedSymbol = ref.watch(selectedIndexSymbolProvider);
    final tf = ref.watch(selectedTimeframeProvider);
    final candlesAsync = ref.watch(activeCandlesProvider);
    final eventsAsync = ref.watch(eventsListProvider);
    final optionsAsync = ref.watch(latestOptionsSnapshotProvider);

    final candles = candlesAsync.value ?? const [];
    final latest = candles.isNotEmpty ? candles.last : null;
    final prev = candles.length >= 2 ? candles[candles.length - 2] : null;
    final changePct = (latest != null && prev != null && prev.close > 0)
        ? ((latest.close - prev.close) / prev.close) * 100.0
        : null;

    final suggestion = candles.isNotEmpty
        ? OptionsTradeAdvisor.advise(
            symbol: selectedSymbol,
            timeframe: tf,
            candles: candles,
            optionsSnapshot: optionsAsync.value,
            events: eventsAsync.value ?? const [],
          )
        : null;

    return AppScaffold(
      title: 'TradeAssist · Options Signals',
      currentRoute: '/',
      actions: [
        IconButton(
          tooltip: 'Refresh Live Data',
          icon: _syncing
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.refresh, size: 20),
          onPressed: _syncing ? null : _syncActiveIndex,
        ),
      ],
      body: RefreshIndicator(
        onRefresh: _syncActiveIndex,
        child: ListView(
          padding: const EdgeInsets.all(14),
          children: [
            // 1. Index Selector
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final idx in kIndianIndices)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(idx.displayName),
                        selected: idx.symbol == selectedSymbol,
                        onSelected: (_) {
                          ref
                              .read(selectedIndexSymbolProvider.notifier)
                              .select(idx.symbol);
                          _syncActiveIndex();
                        },
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // 2. Timeframe Selector
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final item in const [
                    Timeframe.m5,
                    Timeframe.m15,
                    Timeframe.h1,
                    Timeframe.d1,
                  ])
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: ChoiceChip(
                        label: Text(item.code),
                        selected: item == tf,
                        onSelected: (_) {
                          ref
                              .read(selectedTimeframeProvider.notifier)
                              .select(item);
                          _syncActiveIndex();
                        },
                      ),
                    ),
                ],
              ),
            ),
            if (_syncing) ...[
              const SizedBox(height: 8),
              const LinearProgressIndicator(minHeight: 2),
            ],
            if (_syncError != null) ...[
              const SizedBox(height: 8),
              Text(
                _syncError!,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppColors.warning),
              ),
            ],
            const SizedBox(height: 12),

            // 3. Index Price & Candlestick Behavior Card
            _AnimatedCard(
              delayMs: 0,
              child: SectionCard(
                title: '$selectedSymbol · ${tf.code}',
                trailing: DataFreshnessBadge(
                  latestTimestampUtc: latest?.timestampUtc,
                ),
                child: candles.isEmpty
                    ? Text(
                        _syncing
                            ? 'Fetching live $selectedSymbol candles...'
                            : 'Pull down or tap Refresh to fetch $selectedSymbol.',
                        style: Theme.of(context).textTheme.bodySmall,
                      )
                    : Column(
                        children: [
                          MetricRow(
                            label: 'Index Spot',
                            value: IndianFormatters.price(latest?.close),
                          ),
                          MetricRow(
                            label: 'Change',
                            value: IndianFormatters.percent(changePct),
                            valueColor: changePct == null
                                ? null
                                : (changePct >= 0
                                    ? AppColors.bullish
                                    : AppColors.bearish),
                          ),
                          if (suggestion != null) ...[
                            MetricRow(
                              label: 'Market Behavior',
                              value: suggestion.marketBehavior,
                            ),
                            MetricRow(
                              label: 'Candlestick',
                              value: suggestion.learnedPatternSummary,
                            ),
                          ],
                        ],
                      ),
              ),
            ),
            const SizedBox(height: 12),

            // 4. Call / Put Option Signal Card
            if (suggestion != null)
              _AnimatedCard(
                delayMs: 90,
                child: SectionCard(
                  title: 'Option Trade Signal',
                  trailing: _SignalBadge(shouldTrade: suggestion.shouldTrade),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        suggestion.headline,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              color: suggestion.shouldTrade
                                  ? (suggestion.optionType?.code == 'CE'
                                      ? AppColors.bullish
                                      : AppColors.bearish)
                                  : AppColors.warning,
                            ),
                      ),
                      const SizedBox(height: 8),
                      MetricRow(
                        label: 'Hold Duration',
                        value: suggestion.holdingHorizon.label,
                      ),
                      if (suggestion.shouldTrade) ...[
                        MetricRow(
                          label: 'Spot Entry',
                          value: IndianFormatters.price(suggestion.spotEntry),
                        ),
                        MetricRow(
                          label: 'Stop-Loss (Points / Spot)',
                          value: suggestion.spotSlPoints != null
                              ? '-${suggestion.spotSlPoints!.toStringAsFixed(1)} pts (${suggestion.spotStopLoss!.toStringAsFixed(1)})'
                              : '—',
                          valueColor: AppColors.bearish,
                        ),
                        MetricRow(
                          label: 'Target 1 (Points / Spot)',
                          value: suggestion.spotT1Points != null
                              ? '+${suggestion.spotT1Points!.toStringAsFixed(1)} pts (${suggestion.spotTarget1!.toStringAsFixed(1)})'
                              : '—',
                          valueColor: AppColors.bullish,
                        ),
                        MetricRow(
                          label: 'Target 2 (Points / Spot)',
                          value: suggestion.spotT2Points != null
                              ? '+${suggestion.spotT2Points!.toStringAsFixed(1)} pts (${suggestion.spotTarget2!.toStringAsFixed(1)})'
                              : '—',
                          valueColor: AppColors.bullish,
                        ),
                      ] else if (suggestion.noTradeReason != null) ...[
                        Text(
                          'Reason: ${suggestion.noTradeReason}',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppColors.warning),
                        ),
                      ],
                      const Divider(height: 16),
                      for (final r in suggestion.reasoning.take(5))
                        Padding(
                          padding: const EdgeInsets.only(bottom: 3),
                          child: Text(
                            '• $r',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: () => context.go('/charts'),
                        icon: const Icon(Icons.candlestick_chart_outlined, size: 16),
                        label: const Text('View Chart & Patterns'),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _AnimatedCard extends StatelessWidget {
  const _AnimatedCard({required this.delayMs, required this.child});

  final int delayMs;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 260 + delayMs),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 12),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

class _SignalBadge extends StatelessWidget {
  const _SignalBadge({required this.shouldTrade});

  final bool shouldTrade;

  @override
  Widget build(BuildContext context) {
    final color = shouldTrade ? AppColors.bullish : AppColors.warning;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        shouldTrade ? 'SIGNAL ACTIVE' : 'WAIT / NO TRADE',
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
