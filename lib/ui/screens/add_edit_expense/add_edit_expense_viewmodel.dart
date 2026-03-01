import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:myapp/data/repositories/expense_repository.dart';

part 'add_edit_expense_viewmodel.freezed.dart';

@freezed
class AddEditExpenseState with _$AddEditExpenseState {
  const factory AddEditExpenseState({
    @Default(false) bool isLoading,
    Expense? initialExpense,
    @Default('') String amount,
    @Default('') String note,
    DateTime? date,
    String? amountError,
    String? generalError,
  }) = _AddEditExpenseState;
}

class AddEditExpenseViewModel extends StateNotifier<AddEditExpenseState> {
  final ExpenseRepository _expenseRepo;
  final Reader _read;

  AddEditExpenseViewModel(this._read, this._expenseRepo, Expense? initialExpense)
      : super(AddEditExpenseState(initialExpense: initialExpense)) {
    if (initialExpense != null) {
      state = state.copyWith(
        amount: initialExpense.amount.toString(),
        note: initialExpense.note ?? '',
        date: DateTime.fromMillisecondsSinceEpoch(initialExpense.spentAt),
      );
    }
  }

  void onAmountChanged(String value) {
    state = state.copyWith(amount: value, amountError: null, generalError: null);
  }

  void onNoteChanged(String value) {
    state = state.copyWith(note: value, generalError: null);
  }

  void onDateChanged(DateTime value) {
    state = state.copyWith(date: value, generalError: null);
  }

  Future<bool> save() async {
    state = state.copyWith(isLoading: true);

    if (state.amount.isEmpty || double.tryParse(state.amount) == null) {
      state = state.copyWith(amountError: 'Please enter a valid amount', isLoading: false);
      return false;
    }

    try {
      final newExpense = ExpensesCompanion.insert(
        amount: double.parse(state.amount),
        note: state.note,
        spentAt: (state.date ?? DateTime.now()).millisecondsSinceEpoch,
        spentDay: (state.date ?? DateTime.now()).toIso8601String().substring(0, 10),
      );

      if (state.initialExpense != null) {
        await _expenseRepo.updateExpense(state.initialExpense!.id, newExpense);
      } else {
        await _expenseRepo.addExpense(newExpense);
      }
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(generalError: e.toString(), isLoading: false);
      return false;
    }
  }
}

final addEditExpenseViewModelProvider =
    StateNotifierProvider.autoDispose.family<AddEditExpenseViewModel, AddEditExpenseState, Expense?>(
  (ref, initialExpense) => AddEditExpenseViewModel(ref.read, ref.watch(expenseRepositoryProvider), initialExpense),
);
