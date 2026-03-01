import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:myapp/data/repositories/recurring_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'recurring_items_viewmodel.freezed.dart';
part 'recurring_items_viewmodel.g.dart';

@freezed
class RecurringItemsState with _$RecurringItemsState {
  const factory RecurringItemsState({
    @Default([]) List<RecurringItem> items,
    @Default(true) bool isLoading,
    String? error,
  }) = _RecurringItemsState;
}

@riverpod
class RecurringItemsViewModel extends _$RecurringItemsViewModel {
  RecurringRepository get _repo => ref.read(recurringRepositoryProvider);

  @override
  RecurringItemsState build() {
    _repo.watchAll().listen((items) {
      state = state.copyWith(items: items, isLoading: false);
    }).onError((error) {
      state = state.copyWith(error: error.toString(), isLoading: false);
    });
    return const RecurringItemsState();
  }

  Future<void> toggleActive(int id, bool isActive) async {
    final item = state.items.firstWhere((i) => i.id == id);
    final updated = item.copyWith(isActive: isActive);
    await _repo.updateRecurringItem(id, updated.toCompanion(false));
  }

  Future<void> deleteItem(int id) async {
    await _repo.deleteRecurringItem(id);
  }
}
