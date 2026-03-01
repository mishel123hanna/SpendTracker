import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_db.g.dart';

// ---- ENUMS ----
enum Recurrence { daily, weekly, monthly }

// ---- TABLES ----

@DataClassName('Expense')
class Expenses extends Table {
  IntColumn get id => integer().autoIncrement()();
  RealColumn get amount => real()();
  TextColumn get note => text().nullable()();
  TextColumn get category => text().nullable()();
  TextColumn get spentDay => text().named('spent_day')(); // Format: 'YYYY-MM-DD'
  IntColumn get spentAt => integer().named('spent_at')(); // Milliseconds since epoch
  IntColumn get createdAt => integer().named('created_at').withDefault(Constant(DateTime.now().millisecondsSinceEpoch))();
  
  IntColumn get recurringItemId => integer().named('recurring_item_id').nullable().references(RecurringItems, #id)();
  TextColumn get appliedDay => text().named('applied_day').nullable()(); // Format: 'YYYY-MM-DD'

  @override
  List<String> get customConstraints => [
    'UNIQUE (recurring_item_id, spent_day)'
  ];
}

@DataClassName('RecurringItem')
class RecurringItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  RealColumn get amount => real()();
  TextColumn get recurrence => text().map(const EnumNameConverter(Recurrence.values))();
  TextColumn get startDay => text().named('start_day')(); // Format: 'YYYY-MM-DD'
  BoolColumn get isActive => boolean().named('is_active').withDefault(const Constant(true))();
  IntColumn get createdAt => integer().named('created_at').withDefault(Constant(DateTime.now().millisecondsSinceEpoch))();
}

class Balances extends Table {
  IntColumn get id => integer().autoIncrement()();
  RealColumn get value => real()();
  IntColumn get updatedAt => integer().named('updated_at')();
}


// ---- DATABASE CLASS ----

@DriftDatabase(tables: [Expenses, RecurringItems, Balances])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  AppDatabase.forTesting(super.e);

  @override
  int get schemaVersion => 1;

  // ---- QUERIES ----

  // Watch all expenses for a specific day
  Stream<List<Expense>> watchExpensesByDay(String day) {
    return (select(expenses)..where((tbl) => tbl.spentDay.equals(day))).watch();
  }

  // Get the last N expenses
  Future<List<Expense>> getRecentExpenses({int limit = 10}) {
    return (select(expenses)
          ..orderBy([
            (tbl) => OrderingTerm(expression: tbl.spentAt, mode: OrderingMode.desc)
          ])
          ..limit(limit))
        .get();
  }

  // Watch the total sum of expenses for a given date range (e.g., a month)
  Stream<double> watchMonthToDateTotal(String monthStartDay, String monthEndDay) {
    final amount = expenses.amount;
    final query = selectOnly(expenses)
      ..addColumns([amount.sum()])
      ..where(expenses.spentDay.isBetween(Constant(monthStartDay), Constant(monthEndDay)));
    
    return query.map((row) => row.read(amount.sum()) ?? 0.0).watchSingle();
  }

  // Insert a new expense
  Future<int> insertExpense(ExpensesCompanion expense) {
    return into(expenses).insert(expense);
  }

  Future<void> updateExpense(int id, ExpensesCompanion expense) {
    return (update(expenses)..where((tbl) => tbl.id.equals(id))).write(expense);
  }

  // Upsert the balance
  Future upsertBalance(BalancesCompanion balance) {
    return into(balances).insertOnConflictUpdate(balance);
  }

  // --- Recurring Items Queries ---
  Stream<List<RecurringItem>> watchAllRecurringItems() => select(recurringItems).watch();

  Future<int> insertRecurringItem(RecurringItemsCompanion item) => into(recurringItems).insert(item);

  Future<bool> updateRecurringItem(int id, RecurringItemsCompanion item) => (update(recurringItems)..where((tbl) => tbl.id.equals(id))).write(item).then((value) => value > 0);

  Future<int> deleteRecurringItem(int id) => (delete(recurringItems)..where((tbl) => tbl.id.equals(id))).go();

  // Get all active recurring items
  Future<List<RecurringItem>> listRecurringActive() {
    return (select(recurringItems)..where((tbl) => tbl.isActive.equals(true))).get();
  }
}

// ---- DB CONNECTION ----

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
