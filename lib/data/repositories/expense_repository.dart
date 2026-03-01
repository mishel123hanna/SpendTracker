import 'package:myapp/core/utils/date_utils.dart';
import 'package:myapp/data/db/app_db.dart';

class ExpenseRepository {
  final AppDatabase _db;

  ExpenseRepository(this._db);

  Stream<List<Expense>> watchExpensesByDay(DateTime day) {
    final dayStr = DateUtils.toYYYYMMDD(day);
    return _db.watchExpensesByDay(dayStr);
  }

  Future<List<Expense>> getRecentExpenses({int limit = 10}) {
    return _db.getRecentExpenses(limit: limit);
  }

  Stream<double> watchMonthToDateTotal(DateTime month) {
    final monthStart = DateUtils.toYYYYMMDD(DateUtils.getMonthStart(month));
    final monthEnd = DateUtils.toYYYYMMDD(DateUtils.getMonthEnd(month));
    return _db.watchMonthToDateTotal(monthStart, monthEnd);
  }

  Future<double> getDailyTotal(DateTime day) async {
    final dayStr = DateUtils.toYYYYMMDD(day);
    final expenses = await _db.watchExpensesByDay(dayStr).first;
    return expenses.fold(0.0, (sum, item) => sum + item.amount);
  }

  Future<int> addExpense(ExpensesCompanion entry) {
    return _db.into(_db.expenses).insert(entry);
  }

  Future<bool> updateExpense(ExpensesCompanion entry) {
    return _db.update(_db.expenses).replace(entry);
  }

  Future<int> deleteExpense(int id) {
    return (_db.delete(_db.expenses)..where((tbl) => tbl.id.equals(id))).go();
  }
}
