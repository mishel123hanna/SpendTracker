import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:myapp/providers/app_providers.dart';

part 'add_edit_recurring_viewmodel.freezed.dart';

@freezed
class AddEditRecurringState with _$AddEditRecurringState {
  const factory AddEditRecurringState({
    String? title,
    String? amount,
    @Default(Recurrence.daily) Recurrence recurrence,
    DateTime? startDate,
    String? titleError,
    String? amountError,
    String? generalError,
    @Default(false) bool isLoading,
  }) = _AddEditRecurringState;
}

final addEditRecurringViewModelProvider = StateNotifierProvider.family
    .autoDispose<AddEditRecurringViewModel, AddEditRecurringState, RecurringItem?>(
  (ref, item) {
    final db = ref.watch(dbProvider);
    return AddEditRecurringViewModel(db, item);
  },
);

class AddEditRecurringViewModel extends StateNotifier<AddEditRecurringState> {
  final AppDatabase _db;
  final RecurringItem? _initialItem;

  AddEditRecurringViewModel(this._db, this._initialItem)
      : super(AddEditRecurringState(
          title: _initialItem?.title,
          amount: _initialItem?.amount.toString(),
          recurrence: _initialItem?.recurrence ?? Recurrence.daily,
          startDate: _initialItem != null ? DateTime.parse(_initialItem.startDay) : null,
        ));

  void onTitleChanged(String value) => state = state.copyWith(title: value, titleError: null);

  void onAmountChanged(String value) => state = state.copyWith(amount: value, amountError: null);

  void onRecurrenceChanged(Recurrence? value) {
    if (value != null) {
      state = state.copyWith(recurrence: value);
    }
  }

  void onDateChanged(DateTime value) => state = state.copyWith(startDate: value);

  bool _validate() {
    state = state.copyWith(titleError: null, amountError: null, generalError: null);
    bool isValid = true;

    if (state.title == null || state.title!.isEmpty) {
      state = state.copyWith(titleError: 'Title cannot be empty');
      isValid = false;
    }
    if (state.amount == null || double.tryParse(state.amount!) == null) {
      state = state.copyWith(amountError: 'Invalid amount');
      isValid = false;
    }
     if (state.startDate == null) {
      state = state.copyWith(generalError: 'Please select a start date');
      isValid = false;
    }

    return isValid;
  }

  Future<bool> save() async {
    if (!_validate()) return false;

    state = state.copyWith(isLoading: true);
    try {
      final companion = RecurringItemsCompanion(
        title: Value(state.title!),
        amount: Value(double.parse(state.amount!)),
        recurrence: Value(state.recurrence),
        startDay: Value(state.startDate!.toIso8601String().substring(0, 10)),
      );

      if (_initialItem != null) {
        await _db.updateRecurringItem(companion.copyWith(id: Value(_initialItem.id)));
      } else {
        await _db.insertRecurringItem(companion);
      }
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, generalError: e.toString());
      return false;
    }
  }
}
