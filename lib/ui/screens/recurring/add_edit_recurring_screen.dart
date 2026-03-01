import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:myapp/ui/screens/recurring/add_edit_recurring_viewmodel.dart';

class AddEditRecurringScreen extends ConsumerWidget {
  final RecurringItem? item;

  const AddEditRecurringScreen({super.key, this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(addEditRecurringViewModelProvider(item).notifier);
    final state = ref.watch(addEditRecurringViewModelProvider(item));

    return Scaffold(
      appBar: AppBar(
        title: Text(item == null ? 'Add Recurring Item' : 'Edit Recurring Item'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextFormField(
              initialValue: state.title,
              decoration: InputDecoration(
                labelText: 'Title',
                errorText: state.titleError,
                border: const OutlineInputBorder(),
              ),
              onChanged: viewModel.onTitleChanged,
            ),
            const SizedBox(height: 16),
            TextFormField(
              initialValue: state.amount,
              decoration: InputDecoration(
                labelText: 'Amount',
                errorText: state.amountError,
                border: const OutlineInputBorder(),
              ),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: viewModel.onAmountChanged,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<Recurrence>(
              initialValue: state.recurrence,
              decoration: const InputDecoration(
                labelText: 'Recurrence',
                border: OutlineInputBorder(),
              ),
              items: Recurrence.values
                  .map((e) => DropdownMenuItem(value: e, child: Text(e.name)))
                  .toList(),
              onChanged: viewModel.onRecurrenceChanged,
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Start Date'),
              subtitle: Text(
                state.startDate != null ? DateFormat.yMMMd().format(state.startDate!) : 'Not set',
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final newDate = await showDatePicker(
                  context: context,
                  initialDate: state.startDate ?? DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (newDate != null) {
                  viewModel.onDateChanged(newDate);
                }
              },
            ),
            const SizedBox(height: 32),
            if (state.generalError != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Text(
                  state.generalError!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            ElevatedButton(
              onPressed: state.isLoading
                  ? null
                  : () async {
                      if (await viewModel.save()) {
                        Navigator.of(context).pop();
                      }
                    },
              child: state.isLoading ? const CircularProgressIndicator() : const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
