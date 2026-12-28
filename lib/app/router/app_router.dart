import 'package:go_router/go_router.dart';
import '../../features/charts/charts_and_tech_screens.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../features/news/news_screen.dart';

/// Focused 3-tab router: Signals, Chart, News.
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (_, _) => const DashboardScreen()),
    GoRoute(path: '/charts', builder: (_, _) => const CandlestickChartScreen()),
    GoRoute(path: '/news', builder: (_, _) => const NewsScreen()),
  ],
);
