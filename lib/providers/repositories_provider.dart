import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:myapp/data/repositories/balance_repository.dart';
import 'package:myapp/data/repositories/expense_repository.dart';
import 'package:myapp/data/repositories/recurring_repository.dart';

// ---- DATABASE ----

final appDbProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

// ---- REPOSITORIES ----

final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  final db = ref.watch(appDbProvider);
  return ExpenseRepository(db);
});

final recurringRepositoryProvider = Provider<RecurringRepository>((ref) {
  final db = ref.watch(appDbProvider);
  return RecurringRepository(db);
});

final balanceRepositoryProvider = Provider<BalanceRepository>((ref) {
  final db = ref.watch(appDbProvider);
  return BalanceRepository(db);
});
