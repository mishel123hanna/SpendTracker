import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:myapp/providers/repositories_provider.dart';

// ---- UI STATE ----

final selectedDayProvider = StateProvider<DateTime>((ref) => DateTime.now());

// ---- DATA PROVIDERS ----

final dayExpensesProvider = StreamProvider.autoDispose<List<Expense>>((ref) {
  final day = ref.watch(selectedDayProvider);
  final expenseRepo = ref.watch(expenseRepositoryProvider);
  return expenseRepo.watchExpensesByDay(day);
});

final monthToDateTotalProvider = StreamProvider.autoDispose<double>((ref) {
  final month = ref.watch(selectedDayProvider);
  final expenseRepo = ref.watch(expenseRepositoryProvider);
  return expenseRepo.watchMonthToDateTotal(month);
});

final applicableRecurringProvider = FutureProvider.autoDispose<List<RecurringItem>>((ref) {
  final day = ref.watch(selectedDayProvider);
  final recurringRepo = ref.watch(recurringRepositoryProvider);
  return recurringRepo.computeApplicableForDay(day);
});

final balanceProvider = StreamProvider.autoDispose<double>((ref) {
  final balanceRepo = ref.watch(balanceRepositoryProvider);
  return balanceRepo.watchCurrentBalance();
});

// ---- MUTATIONS ----

final applyRecurringProvider = FutureProvider.autoDispose.family<void, RecurringItem>((ref, item) async {
  final day = ref.watch(selectedDayProvider);
  final recurringRepo = ref.watch(recurringRepositoryProvider);
  await recurringRepo.applyRecurringExpense(item, day);
  ref.refresh(applicableRecurringProvider);
  ref.refresh(dayExpensesProvider);
  ref.refresh(monthToDateTotalProvider);
});
