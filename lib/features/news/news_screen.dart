import 'package:drift/drift.dart' show OrderingTerm;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_theme.dart';
import '../../core/database/app_database.dart';
import '../../core/database/database_provider.dart';
import '../../shared/formatters/indian_formatters.dart';
import '../../shared/widgets/app_scaffold.dart';
import '../../shared/widgets/section_card.dart';
import '../shared/app_providers.dart';

class NewsScreen extends ConsumerStatefulWidget {
  const NewsScreen({super.key});

  @override
  ConsumerState<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends ConsumerState<NewsScreen> {
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    Future.microtask(_refreshNews);
  }

  Future<void> _refreshNews() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await ref.read(publicIndexProvider).syncMarketNews();
      ref.read(dataRefreshTickProvider.notifier).bump();
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(dataRefreshTickProvider);
    final db = ref.watch(appDatabaseProvider);

    return AppScaffold(
      title: 'Market News',
      currentRoute: '/news',
      actions: [
        IconButton(
          tooltip: 'Refresh News',
          icon: const Icon(Icons.refresh, size: 20),
          onPressed: _loading ? null : _refreshNews,
        ),
      ],
      body: RefreshIndicator(
        onRefresh: _refreshNews,
        child: FutureBuilder<List<NewsHeadline>>(
          future: (db.select(db.newsHeadlines)
                ..orderBy([
                  (n) => OrderingTerm.desc(n.publicationTimestampUtc),
                ])
                ..limit(30))
              .get(),
          builder: (context, snap) {
            final items = snap.data ?? const [];
            if (_loading && items.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }
            if (items.isEmpty) {
              return ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  SectionCard(
                    title: 'Market News',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _error ?? 'Pull down or tap Refresh to fetch Indian market news.',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 12),
                        FilledButton.icon(
                          onPressed: _refreshNews,
                          icon: const Icon(Icons.refresh, size: 16),
                          label: const Text('Fetch News Now'),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.all(14),
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (context, idx) {
                final n = items[idx];
                final pub = DateTime.fromMillisecondsSinceEpoch(
                  n.publicationTimestampUtc,
                  isUtc: true,
                );
                return SectionCard(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        n.headline,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(
                            n.source,
                            style: const TextStyle(
                              color: AppColors.accent,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            IndianFormatters.istDateTime(pub),
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
