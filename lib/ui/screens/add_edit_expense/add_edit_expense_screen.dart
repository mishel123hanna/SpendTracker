import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:myapp/ui/screens/add_edit_expense/add_edit_expense_viewmodel.dart';

class AddEditExpenseScreen extends ConsumerWidget {
  final Expense? expense;

  const AddEditExpenseScreen({super.key, this.expense});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(addEditExpenseViewModelProvider(expense).notifier);
    final state = ref.watch(addEditExpenseViewModelProvider(expense));

    return Scaffold(
      appBar: AppBar(
        title: Text(expense == null ? 'Add Expense' : 'Edit Expense'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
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
            TextFormField(
              initialValue: state.note,
              decoration: const InputDecoration(
                labelText: 'Note',
                border: OutlineInputBorder(),
              ),
              onChanged: viewModel.onNoteChanged,
            ),
            const SizedBox(height: 16),
            ListTile(
              title: const Text('Date'),
              subtitle: Text(DateFormat.yMMMd().format(state.date ?? DateTime.now())),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final newDate = await showDatePicker(
                  context: context,
                  initialDate: state.date ?? DateTime.now(),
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
              child: state.isLoading
                  ? const CircularProgressIndicator()
                  : const Text('Save Expense'),
            ),
          ],
        ),
      ),
    );
  }
}
