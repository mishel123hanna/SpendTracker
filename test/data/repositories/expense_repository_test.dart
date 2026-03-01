import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/data/db/app_db.dart';
import '../../test_helpers.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = createTestDatabase();
  });

  tearDown(() async {
    await db.close();
  });

  group('Expense Repository Tests', () {
    test('watchMonthToDateTotal sums correctly', () async {
      // 1. Setup: Insert expenses for a specific month
      final now = DateTime.now();
      final startOfMonth = DateTime(now.year, now.month, 1).toIso8601String().substring(0, 10);
      final endOfMonth = DateTime(now.year, now.month + 1, 0).toIso8601String().substring(0, 10);

      await db.insertExpense(ExpensesCompanion.insert(
        amount: 100.0,
        spentDay: startOfMonth,
        spentAt: now.millisecondsSinceEpoch,
      ));
      await db.insertExpense(ExpensesCompanion.insert(
        amount: 50.5,
        spentDay: DateTime(now.year, now.month, 15).toIso8601String().substring(0, 10),
        spentAt: now.millisecondsSinceEpoch,
      ));
      await db.insertExpense(ExpensesCompanion.insert(
        amount: 25.0,
        spentDay: endOfMonth,
        spentAt: now.millisecondsSinceEpoch,
      ));
      // This one should be ignored
      await db.insertExpense(ExpensesCompanion.insert(
        amount: 1000.0,
        spentDay: DateTime(now.year, now.month - 1, 1).toIso8601String().substring(0, 10),
        spentAt: now.millisecondsSinceEpoch,
      ));

      // 2. Act: Watch the month-to-date total
      final stream = db.watchMonthToDateTotal(startOfMonth, endOfMonth);

      // 3. Assert: Verify the sum is correct
      expect(stream, emits(175.5));
    });

    test('dailyTotal is calculated correctly', () async {
       // 1. Setup: Insert expenses for a specific day
      final today = DateTime.now();
      final todayStr = today.toIso8601String().substring(0, 10);

      await db.insertExpense(ExpensesCompanion.insert(
        amount: 20.0,
        spentDay: todayStr,
        spentAt: today.millisecondsSinceEpoch,
      ));

      await db.insertExpense(ExpensesCompanion.insert(
        amount: 30.5,
        spentDay: todayStr,
        spentAt: today.millisecondsSinceEpoch,
      ));

      // This expense should be ignored
      final yesterday = today.subtract(const Duration(days: 1));
      final yesterdayStr = yesterday.toIso8601String().substring(0, 10);
       await db.insertExpense(ExpensesCompanion.insert(
        amount: 10.0,
        spentDay: yesterdayStr,
        spentAt: yesterday.millisecondsSinceEpoch,
      ));

      // 2. Act: Watch the expenses for today
      final stream = db.watchExpensesByDay(todayStr).map((expenses) => expenses.fold(0.0, (prev, e) => prev + e.amount));

       // 3. Assert: Verify the total is correct
      expect(stream, emits(50.5));
    });
  });
}
