import 'package:myapp/data/db/app_db.dart';

bool isApplicable(RecurringItem item, DateTime day) {
  final startDate = DateTime.parse(item.startDay);
  if (day.isBefore(startDate)) return false;

  switch (item.recurrence) {
    case Recurrence.daily:
      return true;
    case Recurrence.weekly:
      return day.weekday == startDate.weekday;
    case Recurrence.monthly:
      if (day.day == startDate.day) {
        return true;
      } else {
        // Handle cases where the start day is > days in the current month
        final lastDayOfMonth = DateTime(day.year, day.month + 1, 0);
        if (startDate.day > lastDayOfMonth.day && day.day == lastDayOfMonth.day) {
          return true;
        }
      }
      return false;
  }
}
