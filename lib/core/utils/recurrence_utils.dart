import 'package:myapp/data/db/app_db.dart';

bool isRecurringItemApplicableOnDate(RecurringItem item, DateTime date) {
  final startDate = DateTime.parse(item.startDay);

  // Clear time portion for accurate date comparison
  final a = DateTime(date.year, date.month, date.day);
  final b = DateTime(startDate.year, startDate.month, startDate.day);

  if (a.isBefore(b)) {
    return false; // Not started yet
  }

  switch (item.recurrence) {
    case Recurrence.daily:
      return true;
    case Recurrence.weekly:
      return a.weekday == b.weekday;
    case Recurrence.monthly:
      if (a.day == b.day) {
        return true;
      }
      // Handle cases where start day is > days in current month (e.g., 31st started, current month is Feb)
      if (b.day > _daysInMonth(a)) {
        return a.day == _daysInMonth(a);
      }
      return false;
    default:
      return false;
  }
}

int _daysInMonth(DateTime date) {
  return DateTime(date.year, date.month + 1, 0).day;
}
