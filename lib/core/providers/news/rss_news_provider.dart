import 'package:http/http.dart' as http;
import 'package:xml/xml.dart';
import '../provider_errors.dart';
import '../provider_interfaces.dart';

/// Fetches supported public RSS/Atom news headlines directly on-device.
/// Stores only headline, source, publication time, URL, category, and instrument tags.
/// Never copies restricted full articles.
class RssNewsProvider implements NewsDataProvider {
  RssNewsProvider({
    this.feedUrl = 'https://www.rbi.org.in/pressreleases_rss.xml',
    this.sourceName = 'RBI Press Releases',
    this.defaultCategory = 'RBI_ANNOUNCEMENT',
    http.Client? httpClient,
  }) : _client = httpClient ?? http.Client();

  final String feedUrl;
  final String sourceName;
  final String defaultCategory;
  final http.Client _client;

  @override
  String get providerId => 'public_rss_news';

  @override
  Future<List<NewsHeadline>> fetchHeadlines({String? filterSymbol}) async {
    final resp = await _client.get(Uri.parse(feedUrl));
    if (resp.statusCode < 200 || resp.statusCode >= 300) {
      throw ProviderNetworkException(
        'News feed HTTP ${resp.statusCode}',
        statusCode: resp.statusCode,
      );
    }

    final doc = XmlDocument.parse(resp.body);
    final items = doc.findAllElements('item');
    final now = DateTime.now().toUtc();
    final headlines = <NewsHeadline>[];

    for (final item in items) {
      final title = item.getElement('title')?.innerText.trim() ?? '';
      final link = item.getElement('link')?.innerText.trim() ?? '';
      final pubDateRaw = item.getElement('pubDate')?.innerText.trim() ?? '';
      if (title.isEmpty || link.isEmpty) continue;

      final pubDate = DateTime.tryParse(pubDateRaw)?.toUtc() ?? now;
      final upperTitle = title.toUpperCase();
      if (filterSymbol != null &&
          filterSymbol.isNotEmpty &&
          !upperTitle.contains(filterSymbol.toUpperCase())) {
        continue;
      }

      headlines.add(
        NewsHeadline(
          headline: title,
          source: sourceName,
          publicationTimestampUtc: pubDate,
          url: link,
          category: defaultCategory,
          relatedInstruments: filterSymbol != null ? [filterSymbol.toUpperCase()] : const [],
          importedAtUtc: now,
          providerId: providerId,
        ),
      );
    }
    return headlines;
  }
}
