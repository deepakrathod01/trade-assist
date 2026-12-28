import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import '../../app/theme/app_theme.dart';

/// Clean dark matte scaffold with 3 focused trader tabs: Signals, Chart, News.
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.title,
    required this.currentRoute,
    required this.body,
    this.actions,
    this.floatingActionButton,
  });

  final String title;
  final String currentRoute;
  final Widget body;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const Icon(Icons.bolt, color: AppColors.accent, size: 20),
            const SizedBox(width: 8),
            Flexible(
              child: Text(title, overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
        actions: actions,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.border),
        ),
      ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          switchInCurve: Curves.easeOutCubic,
          child: KeyedSubtree(
            key: ValueKey<String>(currentRoute),
            child: body,
          ),
        ),
      ),
      bottomNavigationBar: _BottomTraderNav(currentRoute: currentRoute),
      floatingActionButton: floatingActionButton,
    );
  }
}

class _BottomTraderNav extends StatelessWidget {
  const _BottomTraderNav({required this.currentRoute});

  final String currentRoute;

  static const _tabs = [
    (route: '/', label: 'Signals', icon: Icons.auto_graph),
    (route: '/charts', label: 'Chart', icon: Icons.candlestick_chart_outlined),
    (route: '/news', label: 'News', icon: Icons.newspaper_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final idx = _tabs.indexWhere((t) => t.route == currentRoute);
    final selectedIndex = idx >= 0 ? idx : 0;

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: NavigationBar(
        height: 62,
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.accentMuted,
        selectedIndex: selectedIndex,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (i) {
          final target = _tabs[i].route;
          if (target != currentRoute) {
            context.go(target);
          }
        },
        destinations: [
          for (final t in _tabs)
            NavigationDestination(
              icon: Icon(t.icon, size: 20, color: AppColors.textSecondary),
              selectedIcon: Icon(t.icon, size: 20, color: AppColors.accent),
              label: t.label,
            ),
        ],
      ),
    );
  }
}
