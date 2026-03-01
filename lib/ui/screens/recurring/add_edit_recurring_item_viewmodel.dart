import 'package:drift/drift.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:myapp/core/utils/date_utils.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:myapp/data/repositories/recurring_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'add_edit_recurring_item_viewmodel.freezed.dart';
part 'add_edit_recurring_item_viewmodel.g.dart';

@freezed
class AddEditRecurringItemState with _$AddEditRecurringItemState {
  const factory AddEditRecurringItemState({
    String? title,
    String? amount,
    @Default(Recurrence.daily) Recurrence recurrence,
    DateTime? startDate,
    @Default(true) bool isActive,
    
    String? titleError,
    String? amountError,
    String? generalError,

    @Default(false) bool isLoading,
    @Default(false) bool isSaved,
  }) = _AddEditRecurringItemState;
}

@riverpod
class AddEditRecurringItemViewModel extends _$AddEditRecurringItemViewModel {

  RecurringRepository get _repo => ref.read(recurringRepositoryProvider);
  int? _initialItemId;

  @override
  AddEditRecurringItemState build(RecurringItem? item) {
    if (item != null) {
      _initialItemId = item.id;
      return AddEditRecurringItemState(
        title: item.title,
        amount: item.amount.toString(),
        recurrence: item.recurrence,
        startDate: DateTime.parse(item.startDay),
        isActive: item.isActive,
      );
    }
    return const AddEditRecurringItemState();
  }

  void onTitleChanged(String value) => state = state.copyWith(title: value, titleError: null);
  void onAmountChanged(String value) => state = state.copyWith(amount: value, amountError: null);
  void onRecurrenceChanged(Recurrence value) => state = state.copyWith(recurrence: value);
  void onStartDateChanged(DateTime value) => state = state.copyWith(startDate: value);
  void onIsActiveChanged(bool value) => state = state.copyWith(isActive: value);

  bool _validate() {
    bool isValid = true;
    if (state.title == null || state.title!.isEmpty) {
      state = state.copyWith(titleError: 'Title cannot be empty');
      isValid = false;
    }
    final amount = double.tryParse(state.amount ?? '');
    if (amount == null || amount <= 0) {
      state = state.copyWith(amountError: 'Please enter a valid amount');
      isValid = false;
    }
    if (state.startDate == null) {
      state = state.copyWith(generalError: 'Please select a start date');
      isValid = false;
    }
    return isValid;
  }

  Future<void> save() async {
    if (!_validate()) return;

    state = state.copyWith(isLoading: true, generalError: null);

    final companion = RecurringItemsCompanion(
      title: Value(state.title!),
      amount: Value(double.parse(state.amount!)),
      recurrence: Value(state.recurrence),
      startDay: Value(DateUtils.toYYYYMMDD(state.startDate!)),
      isActive: Value(state.isActive),
    );

    try {
      if (_initialItemId != null) {
        await _repo.updateRecurringItem(_initialItemId!, companion);
      } else {
        await _repo.addRecurringItem(companion);
      }
      state = state.copyWith(isSaved: true, isLoading: false);
    } catch (e) {
      state = state.copyWith(generalError: e.toString(), isLoading: false);
    }
  }
}
