import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:myapp/ui/screens/recurring/add_edit_recurring_screen.dart';
import 'package:myapp/ui/screens/recurring/recurring_items_viewmodel.dart';

class RecurringItemsScreen extends ConsumerWidget {
  const RecurringItemsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(recurringItemsViewModelProvider.notifier);
    final state = ref.watch(recurringItemsViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Recurring Items')),
      body: state.when(
        data: (items) => ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return Dismissible(
              key: ValueKey(item.id),
              direction: DismissDirection.endToStart,
              background: Container(
                color: Colors.red,
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20.0),
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              onDismissed: (_) => viewModel.deleteRecurringItem(item.id),
              child: ListTile(
                title: Text(item.title),
                subtitle: Text(
                    '${NumberFormat.simpleCurrency().format(item.amount)} - ${item.recurrence.name}'),
                trailing: Switch(
                  value: item.isActive,
                  onChanged: (value) => viewModel.toggleActive(item),
                ),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => AddEditRecurringScreen(item: item),
                  ),
                ),
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const AddEditRecurringScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
