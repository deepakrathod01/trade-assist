import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:trade_assist/app/app.dart';
import 'package:trade_assist/core/database/app_database.dart';
import 'package:trade_assist/core/database/database_provider.dart';
import 'package:trade_assist/core/providers/public_index_provider.dart';
import 'package:trade_assist/core/utils/time_utils.dart';
import 'package:trade_assist/features/shared/app_providers.dart';
import 'package:trade_assist/shared/formatters/indian_formatters.dart';
import 'package:trade_assist/shared/widgets/metric_row.dart';

void main() {
  group('TimeUtils', () {
    test('parses naive ISO timestamp as IST (+05:30) and normalizes to UTC', () {
      final utc = TimeUtils.parseToUtc('2026-12-27 09:15:00');
      expect(utc, isNotNull);
      expect(utc!.isUtc, isTrue);
      expect(utc.hour, 3);
      expect(utc.minute, 45);
    });

    test('parses explicit UTC Z timestamp without shifting', () {
      final utc = TimeUtils.parseToUtc('2026-12-27T09:15:00Z');
      expect(utc, isNotNull);
      expect(utc!.hour, 9);
      expect(utc.minute, 15);
    });

    test('detects Indian market session hours (09:15 - 15:30 IST, weekday)', () {
      final open = DateTime.utc(2026, 12, 28, 3, 45);
      final close = DateTime.utc(2026, 12, 28, 10, 0);
      final afterClose = DateTime.utc(2026, 12, 28, 10, 1);
      final sunday = DateTime.utc(2026, 12, 27, 4, 30);

      expect(TimeUtils.isWithinIndianMarketSession(open), isTrue);
      expect(TimeUtils.isWithinIndianMarketSession(close), isTrue);
      expect(TimeUtils.isWithinIndianMarketSession(afterClose), isFalse);
      expect(TimeUtils.isWithinIndianMarketSession(sunday), isFalse);
    });
  });

  group('IndianFormatters', () {
    test('renders null values explicitly as em-dash, never zero', () {
      expect(IndianFormatters.price(null), '—');
      expect(IndianFormatters.inr(null), '—');
      expect(IndianFormatters.volume(null), '—');
      expect(IndianFormatters.percent(null), '—');
    });

    test('formats Indian lakhs and crores accurately', () {
      expect(IndianFormatters.compactInr(250000), '₹2.50 L');
      expect(IndianFormatters.compactInr(12500000), '₹1.25 Cr');
    });
  });

  testWidgets('TradeAssistApp renders 3-tab Signals screen with index chips',
      (WidgetTester tester) async {
    final testDb = AppDatabase.forTesting(NativeDatabase.memory());
    addTearDown(testDb.close);
    final mockClient = MockClient((_) async => http.Response('{"chart":{"result":[]}}', 200));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(testDb),
          publicIndexProvider.overrideWithValue(
            PublicIndexProvider(testDb, httpClient: mockClient),
          ),
        ],
        child: const TradeAssistApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('TradeAssist · Options Signals'), findsOneWidget);
    expect(find.text('NIFTY 50'), findsOneWidget);
    expect(find.text('BANK NIFTY'), findsOneWidget);
    expect(find.text('FIN NIFTY'), findsOneWidget);
    expect(find.text('Signals'), findsOneWidget);
    expect(find.text('Chart'), findsOneWidget);
    expect(find.text('News'), findsOneWidget);
  });

  testWidgets('MetricRow wraps long values on narrow screens without overflow',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 320,
            child: MetricRow(
              label: 'Rate Limits',
              value:
                  'Historical: 3/sec (180/min) · Quote: 1/sec (50 tokens) · Static IP required',
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('Rate Limits'), findsOneWidget);
  });
}
