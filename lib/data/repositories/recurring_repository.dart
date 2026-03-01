import 'package:drift/drift.dart';
import 'package:myapp/core/utils/date_utils.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:myapp/logic/recurrence.dart';

class RecurringRepository {
  final AppDatabase _db;

  RecurringRepository(this._db);

  Stream<List<RecurringItem>> watchAll() {
    return _db.watchAllRecurringItems();
  }

  Future<int> addRecurringItem(RecurringItemsCompanion entry) {
    return _db.insertRecurringItem(entry);
  }

  Future<bool> updateRecurringItem(int id, RecurringItemsCompanion entry) {
    return _db.updateRecurringItem(id, entry);
  }

  Future<int> deleteRecurringItem(int id) {
    return _db.deleteRecurringItem(id);
  }

  Future<List<RecurringItem>> computeApplicableForDay(DateTime day) async {
    final allActive = await _db.listRecurringActive();
    final applicable = <RecurringItem>[];

    for (final item in allActive) {
      if (isApplicable(item, day)) {
        final dayStr = DateUtils.toYYYYMMDD(day);
        final applied = await (_db.select(_db.expenses)
              ..where((tbl) => tbl.recurringItemId.equals(item.id))
              ..where((tbl) => tbl.appliedDay.equals(dayStr)))
            .get();

        if (applied.isEmpty) {
          applicable.add(item);
        }
      }
    }
    return applicable;
  }

  Future<int> applyRecurringExpense(RecurringItem item, DateTime day) {
    final dayStr = DateUtils.toYYYYMMDD(day);
    final newExpense = ExpensesCompanion.insert(
      amount: item.amount,
      note: Value(item.title),
      spentDay: dayStr,
      spentAt: day.millisecondsSinceEpoch,
      recurringItemId: Value(item.id),
      appliedDay: Value(dayStr),
    );
    return _db.insertExpense(newExpense);
  }
}
