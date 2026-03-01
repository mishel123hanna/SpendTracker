import 'package:intl/intl.dart';

class DateUtils {
  static final _formatter = DateFormat('yyyy-MM-dd');

  /// Formats a DateTime object into 'YYYY-MM-DD' string.
  static String toYYYYMMDD(DateTime dt) {
    return _formatter.format(dt);
  }

  /// Returns the first day of the month for the given date.
  static DateTime getMonthStart(DateTime dt) {
    return DateTime(dt.year, dt.month, 1);
  }

  /// Returns the last day of the month for the given date.
  static DateTime getMonthEnd(DateTime dt) {
    return DateTime(dt.year, dt.month + 1, 0);
  }
}
