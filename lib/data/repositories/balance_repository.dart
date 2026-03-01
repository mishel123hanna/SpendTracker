import 'package:drift/drift.dart';
import 'package:myapp/data/db/app_db.dart';

class BalanceRepository {
  final AppDatabase _db;

  BalanceRepository(this._db);

  Stream<double> watchCurrentBalance() {
    return (_db.select(_db.balance)
          ..orderBy([
            (tbl) => OrderingTerm(expression: tbl.updatedAt, mode: OrderingMode.desc)
          ])
          ..limit(1))
        .watchSingle()
        .map((row) => row.value);
  }

  Future<double> getCurrentBalance() async {
    final result = await (_db.select(_db.balance)
          ..orderBy([
            (tbl) => OrderingTerm(expression: tbl.updatedAt, mode: OrderingMode.desc)
          ])
          ..limit(1))
        .getSingleOrNull();
    return result?.value ?? 0.0;
  }

  Future<void> setBalance(double value) {
    final companion = BalanceCompanion(
      value: Value(value),
      updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
    );
    return _db.upsertBalance(companion);
  }
}
