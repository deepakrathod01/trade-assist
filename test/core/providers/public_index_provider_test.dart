import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:trade_assist/core/database/app_database.dart';
import 'package:trade_assist/core/providers/public_index_provider.dart';
import 'package:trade_assist/models/market/market_models.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async => db.close());

  test('PublicIndexProvider fetches Yahoo v8 NIFTY candles and skips duplicates', () async {
    final mockJson = jsonEncode({
      'chart': {
        'result': [
          {
            'timestamp': [1766806500, 1766807400],
            'indicators': {
              'quote': [
                {
                  'open': [24000.0, 24020.0],
                  'high': [24050.0, 24070.0],
                  'low': [23990.0, 24010.0],
                  'close': [24020.0, 24060.0],
                  'volume': [100000, 120000],
                }
              ]
            }
          }
        ]
      }
    });

    final client = MockClient((_) async => http.Response(mockJson, 200));
    final provider = PublicIndexProvider(db, httpClient: client);

    final count1 = await provider.syncIndex(
      index: kIndianIndices.first,
      timeframe: Timeframe.m15,
    );
    expect(count1, 2);

    final count2 = await provider.syncIndex(
      index: kIndianIndices.first,
      timeframe: Timeframe.m15,
    );
    expect(count2, 0);

    final candles = await db.select(db.historicalCandles).get();
    expect(candles.length, 2);
  });
}
