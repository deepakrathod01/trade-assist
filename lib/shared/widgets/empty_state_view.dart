import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../app/theme/app_theme.dart';

/// Honest empty state displayed when no local market data has been imported.
class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    required this.title,
    required this.message,
    this.icon = Icons.storage_outlined,
    this.actionLabel = 'Open Market Data Centre',
    this.actionRoute = '/data-centre',
    this.secondaryActionLabel,
    this.secondaryActionRoute = '/import',
    this.onAction,
  });

  final String title;
  final String message;
  final IconData icon;
  final String? actionLabel;
  final String actionRoute;
  final String? secondaryActionLabel;
  final String secondaryActionRoute;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 32, color: AppColors.textMuted),
                const SizedBox(height: 12),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 6),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                if (actionLabel != null) ...[
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: onAction ?? () => context.go(actionRoute),
                    icon: const Icon(Icons.sync_outlined, size: 16),
                    label: Text(actionLabel!),
                  ),
                ],
                if (secondaryActionLabel != null && onAction == null) ...[
                  const SizedBox(height: 8),
                  TextButton.icon(
                    onPressed: () => context.go(secondaryActionRoute),
                    icon: const Icon(Icons.upload_file_outlined, size: 16),
                    label: Text(secondaryActionLabel!),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
