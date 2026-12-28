import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_theme.dart';
import '../../engines/indicators/technical_indicators.dart';
import '../../engines/patterns/candlestick_engine.dart';
import '../../engines/price_action/market_structure_engine.dart';
import '../../models/market/market_models.dart';
import '../../shared/components/candlestick_chart_widget.dart';
import '../../shared/formatters/indian_formatters.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/empty_state_view.dart';
import '../shared/app_providers.dart';

class CandlestickChartScreen extends ConsumerStatefulWidget {
  const CandlestickChartScreen({super.key});

  @override
  ConsumerState<CandlestickChartScreen> createState() =>
      _CandlestickChartScreenState();
}

class _CandlestickChartScreenState
    extends ConsumerState<CandlestickChartScreen> {
  CandleModel? _inspected;
  bool _showEma = true;

  @override
  Widget build(BuildContext context) {
    final inst = ref.watch(activeInstrumentProvider).value;
    final tf = ref.watch(selectedTimeframeProvider);
    final candlesAsync = ref.watch(activeCandlesProvider);

    return AppScaffold(
      title: inst != null ? '${inst.symbol} Chart' : 'Candlestick Chart',
      currentRoute: '/charts',
      actions: [
        IconButton(
          tooltip: 'Toggle EMA(20)',
          icon: Icon(
            Icons.show_chart,
            color: _showEma ? AppColors.accent : AppColors.textMuted,
          ),
          onPressed: () => setState(() => _showEma = !_showEma),
        ),
      ],
      body: candlesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (candles) {
          if (inst == null || candles.isEmpty) {
            return const EmptyStateView(
              title: 'No Candles Loaded',
              message: 'Go to Signals and pull down to fetch live index candles.',
              icon: Icons.candlestick_chart_outlined,
              actionLabel: 'Go to Signals',
              actionRoute: '/',
            );
          }

          final activeBar = _inspected ?? candles.last;
          final ema20 = _showEma
              ? TechnicalIndicators.ema(
                  candles.map((c) => c.close).toList(),
                  20,
                )
              : null;
          final patterns = CandlestickEngine.detect(candles);
          final struct = MarketStructureEngine.analyze(candles);
          final latestPat = patterns.isNotEmpty ? patterns.last : null;

          return Column(
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
                            setState(() => _inspected = null);
                            ref
                                .read(selectedTimeframeProvider.notifier)
                                .select(item);
                          },
                        ),
                      ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                color: AppColors.surface,
                child: Text(
                  '${IndianFormatters.istDateTime(activeBar.timestampUtc)}  '
                  'O:${IndianFormatters.price(activeBar.open)} '
                  'H:${IndianFormatters.price(activeBar.high)} '
                  'L:${IndianFormatters.price(activeBar.low)} '
                  'C:${IndianFormatters.price(activeBar.close)}',
                  style: AppTheme.monoNumeric.copyWith(fontSize: 11),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: CandlestickChartWidget(
                    candles: candles,
                    emaOverlay: ema20,
                    onSelectedCandleChanged: (c) =>
                        setState(() => _inspected = c),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  border: Border(top: BorderSide(color: AppColors.border)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      latestPat != null
                          ? 'Latest Pattern: ${latestPat.pattern.label} (${latestPat.bias})'
                          : 'Latest Pattern: None detected',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Structure: ${struct.trend.name.toUpperCase()} · '
                      'S: ${struct.supportLevels.isEmpty ? '—' : struct.supportLevels.take(2).map((e) => e.toStringAsFixed(0)).join(', ')} · '
                      'R: ${struct.resistanceLevels.isEmpty ? '—' : struct.resistanceLevels.take(2).map((e) => e.toStringAsFixed(0)).join(', ')}',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
