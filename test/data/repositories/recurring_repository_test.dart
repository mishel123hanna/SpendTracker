import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:drift/drift.dart';
import '../../test_helpers.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = createTestDatabase();
  });

  tearDown(() async {
    await db.close();
  });

  group('Recurring Repository Tests', () {
    test('applying a recurring item twice on the same day fails', () async {
      // 1. Setup: Create a recurring item
      final todayStr = DateTime.now().toIso8601String().substring(0, 10);
      final recurringItem = RecurringItemsCompanion.insert(
        title: 'Test Item',
        amount: 50.0,
        recurrence: Recurrence.daily,
        startDay: todayStr,
      );
      final recurringId = await db.insertRecurringItem(recurringItem);

      // 2. Act: Apply the item once
      final firstApplication = ExpensesCompanion.insert(
        amount: 50.0,
        spentDay: todayStr,
        spentAt: DateTime.now().millisecondsSinceEpoch,
        recurringItemId: Value(recurringId),
        appliedDay: Value(todayStr),
      );
      await db.insertExpense(firstApplication);

      // 3. Assert: Applying it again should throw an exception
      final secondApplication = ExpensesCompanion.insert(
        amount: 50.0,
        spentDay: todayStr,
        spentAt: DateTime.now().millisecondsSinceEpoch,
        recurringItemId: Value(recurringId),
        appliedDay: Value(todayStr),
      );
      
      expect(
        () => db.insertExpense(secondApplication),
        throwsA(isA<SqliteException>()),
      );
    });
  });
}
