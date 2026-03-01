import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:myapp/providers/app_providers.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDay = ref.watch(selectedDayProvider);
    final dayExpenses = ref.watch(dayExpensesProvider);
    final applicableRecurring = ref.watch(applicableRecurringProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Today\'s Expenses'),
        actions: [
          IconButton(
            icon: const Icon(Icons.receipt_long),
            onPressed: () => context.go('/recurring'),
            tooltip: 'Recurring Items',
          ),
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () async {
              final newDate = await showDatePicker(
                context: context,
                initialDate: selectedDay,
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
              );
              if (newDate != null) {
                ref.read(selectedDayProvider.notifier).state = newDate;
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDateHeader(context, selectedDay),
              const SizedBox(height: 24),
              _buildRecurringSection(context, ref, applicableRecurring),
              const SizedBox(height: 24),
              _buildExpensesSection(context, dayExpenses),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.go('/expense/add'),
        label: const Text('Add Expense'),
        icon: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildDateHeader(BuildContext context, DateTime date) {
    return Text(
      DateFormat.yMMMEd().format(date),
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
    );
  }

  Widget _buildRecurringSection(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<List<RecurringItem>> applicableRecurring,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recurring Items',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        applicableRecurring.when(
          data: (items) {
            if (items.isEmpty) {
              return const Text('No recurring items to apply today.');
            }
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (context, index) {
                final item = items[index];
                return Card(
                  child: ListTile(
                    title: Text(item.title),
                    subtitle: Text(
                      NumberFormat.simpleCurrency(locale: 'en_US')
                          .format(item.amount),
                    ),
                    trailing: ElevatedButton(
                      onPressed: () {
                        ref.read(applyRecurringProvider(item));
                      },
                      child: const Text('Apply'),
                    ),
                  ),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Text('Error: $err'),
        ),
      ],
    );
  }

  Widget _buildExpensesSection(
    BuildContext context,
    AsyncValue<List<Expense>> dayExpenses,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Today\'s Expenses',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        dayExpenses.when(
          data: (expenses) {
            if (expenses.isEmpty) {
              return const Text('No expenses logged for this day yet.');
            }
            final total =
                expenses.fold(0.0, (sum, item) => sum + item.amount);
            return Column(
              children: [
                Text(
                  'Total: ${NumberFormat.simpleCurrency(locale: 'en_US').format(total)}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: expenses.length,
                  itemBuilder: (context, index) {
                    final expense = expenses[index];
                    return Card(
                      child: ListTile(
                        title: Text(expense.note ?? 'No note'),
                        subtitle: Text(
                          DateFormat.jm().format(
                            DateTime.fromMillisecondsSinceEpoch(expense.spentAt),
                          ),
                        ),
                        trailing: Text(
                          NumberFormat.simpleCurrency(locale: 'en_US')
                              .format(expense.amount),
                        ),
                        onTap: () => context.go('/expense/edit', extra: expense),
                      ),
                    );
                  },
                ),
              ],
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Text('Error: $err'),
        ),
      ],
    );
  }
}
