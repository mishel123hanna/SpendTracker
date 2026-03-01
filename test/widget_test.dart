import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/app/router.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:myapp/providers/app_providers.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('App starts and TodayScreen is shown', (WidgetTester tester) async {
    // Create an in-memory database for testing.
    final db = createTestDatabase();

    // Build our app and trigger a frame.
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          // Override the dbProvider to use the in-memory database.
          dbProvider.overrideWithValue(db),
        ],
        child: MaterialApp.router(
          routerConfig: router,
        ),
      ),
    );

    // Wait for all animations to complete.
    await tester.pumpAndSettle();

    // Verify that the TodayScreen is displayed.
    expect(find.text('Today\'s Expenses'), findsOneWidget);
  });
}
