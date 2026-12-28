import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_theme.dart';
import '../../core/utils/time_utils.dart';

enum FreshnessState { fresh, aging, stale, missing }

/// Displays explicit data freshness status and timestamp age.
class DataFreshnessBadge extends StatelessWidget {
  const DataFreshnessBadge({
    super.key,
    required this.latestTimestampUtc,
    this.staleAfter = const Duration(days: 3),
    this.agingAfter = const Duration(hours: 12),
    this.labelPrefix,
  });

  final DateTime? latestTimestampUtc;
  final Duration staleAfter;
  final Duration agingAfter;
  final String? labelPrefix;

  FreshnessState get _state {
    if (latestTimestampUtc == null) return FreshnessState.missing;
    final age = DateTime.now().toUtc().difference(latestTimestampUtc!);
    if (age > staleAfter) return FreshnessState.stale;
    if (age > agingAfter) return FreshnessState.aging;
    return FreshnessState.fresh;
  }

  @override
  Widget build(BuildContext context) {
    final state = _state;
    final (Color color, Color bg, String text) = switch (state) {
      FreshnessState.fresh => (
          AppColors.bullish,
          AppColors.bullishMuted,
          TimeUtils.formatAge(
            DateTime.now().toUtc().difference(latestTimestampUtc!),
          ),
        ),
      FreshnessState.aging => (
          AppColors.warning,
          AppColors.warningMuted,
          TimeUtils.formatAge(
            DateTime.now().toUtc().difference(latestTimestampUtc!),
          ),
        ),
      FreshnessState.stale => (
          AppColors.bearish,
          AppColors.bearishMuted,
          'STALE (${TimeUtils.formatAge(DateTime.now().toUtc().difference(latestTimestampUtc!))})',
        ),
      FreshnessState.missing => (
          AppColors.textMuted,
          AppColors.surfaceElevated,
          'NO DATA',
        ),
    };

    final display = labelPrefix == null ? text : '$labelPrefix: $text';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        display,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    );
  }
}
