import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/core/utils/recurrence_utils.dart';
import 'package:myapp/data/db/app_db.dart';

void main() {
  group('isRecurringItemApplicableOnDate', () {
    test('Daily recurrence should be true on or after start date', () {
      final item = RecurringItem(
        id: 1, 
        title: 'Test', 
        amount: 10, 
        recurrence: Recurrence.daily,
        startDay: '2024-01-01',
        isActive: true,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      );
      expect(isRecurringItemApplicableOnDate(item, DateTime(2024, 1, 1)), isTrue);
      expect(isRecurringItemApplicableOnDate(item, DateTime(2024, 1, 2)), isTrue);
      expect(isRecurringItemApplicableOnDate(item, DateTime(2023, 12, 31)), isFalse);
    });

    test('Weekly recurrence should be true on same weekday', () {
      final item = RecurringItem(
        id: 1, 
        title: 'Test', 
        amount: 10, 
        recurrence: Recurrence.weekly,
        startDay: '2024-01-01', // Monday
        isActive: true,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      );
      expect(isRecurringItemApplicableOnDate(item, DateTime(2024, 1, 8)), isTrue); // Next Monday
      expect(isRecurringItemApplicableOnDate(item, DateTime(2024, 1, 2)), isFalse); // Tuesday
    });

    test('Monthly recurrence on same day should be true', () {
      final item = RecurringItem(
        id: 1, 
        title: 'Test', 
        amount: 10, 
        recurrence: Recurrence.monthly,
        startDay: '2024-01-15',
        isActive: true,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      );
      expect(isRecurringItemApplicableOnDate(item, DateTime(2024, 2, 15)), isTrue);
      expect(isRecurringItemApplicableOnDate(item, DateTime(2024, 2, 16)), isFalse);
    });

    test('Monthly recurrence handles shorter months correctly', () {
      final item = RecurringItem(
        id: 1, 
        title: 'Test', 
        amount: 10, 
        recurrence: Recurrence.monthly,
        startDay: '2024-01-31',
        isActive: true,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      );
      expect(isRecurringItemApplicableOnDate(item, DateTime(2024, 2, 29)), isTrue); // Leap year Feb
      expect(isRecurringItemApplicableOnDate(item, DateTime(2025, 2, 28)), isTrue); // Non-leap-year Feb
      expect(isRecurringItemApplicableOnDate(item, DateTime(2024, 3, 31)), isTrue);
      expect(isRecurringItemApplicableOnDate(item, DateTime(2024, 4, 30)), isTrue);
    });
  });
}
