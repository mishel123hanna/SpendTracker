import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:myapp/logic/recurrence.dart';

void main() {
  group('Recurrence Logic Tests', () {
    // --- Daily --- 
    test('Daily recurrence should apply every day after start date', () {
      final item = RecurringItem(id: 1, title: 'Test', amount: 10, recurrence: Recurrence.daily, startDay: '2023-10-26');
      expect(isApplicable(item, DateTime(2023, 10, 25)), isFalse); // Before start date
      expect(isApplicable(item, DateTime(2023, 10, 26)), isTrue);  // On start date
      expect(isApplicable(item, DateTime(2023, 10, 27)), isTrue);  // After start date
    });

    // --- Weekly --- 
    test('Weekly recurrence should apply on the same weekday', () {
      // Starts on a Thursday
      final item = RecurringItem(id: 1, title: 'Test', amount: 10, recurrence: Recurrence.weekly, startDay: '2023-10-26');
      expect(isApplicable(item, DateTime(2023, 11, 1)), isFalse); // Wednesday
      expect(isApplicable(item, DateTime(2023, 11, 2)), isTrue);  // Thursday
      expect(isApplicable(item, DateTime(2023, 11, 3)), isFalse); // Friday
    });

    // --- Monthly --- 
    test('Monthly recurrence should apply on the same day of the month', () {
      final item = RecurringItem(id: 1, title: 'Test', amount: 10, recurrence: Recurrence.monthly, startDay: '2023-10-15');
      expect(isApplicable(item, DateTime(2023, 11, 14)), isFalse);
      expect(isApplicable(item, DateTime(2023, 11, 15)), isTrue);
      expect(isApplicable(item, DateTime(2023, 12, 15)), isTrue);
    });

    test('Monthly recurrence on 31st should apply on last day of shorter months', () {
      final item = RecurringItem(id: 1, title: 'Test', amount: 10, recurrence: Recurrence.monthly, startDay: '2023-10-31');
      
      // October (31 days)
      expect(isApplicable(item, DateTime(2023, 10, 31)), isTrue);
      
      // November (30 days) 
      expect(isApplicable(item, DateTime(2023, 11, 30)), isTrue);
      expect(isApplicable(item, DateTime(2023, 11, 29)), isFalse);

      // February (28 days)
      expect(isApplicable(item, DateTime(2024, 2, 29)), isTrue); // Leap year
      expect(isApplicable(item, DateTime(2025, 2, 28)), isTrue); // Non-leap year
    });
  });
}
