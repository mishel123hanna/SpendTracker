import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myapp/data/db/app_db.dart';
import 'package:myapp/ui/screens/add_edit_expense/add_edit_expense_screen.dart';
import 'package:myapp/ui/screens/recurring/add_edit_recurring_screen.dart';
import 'package:myapp/ui/screens/recurring/recurring_items_screen.dart';
import 'package:myapp/ui/screens/today/today_screen.dart';

// Placeholder Screens
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Text('Dashboard')));
}

final router = GoRouter(
  initialLocation: '/today',
  routes: [
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: '/today',
      builder: (context, state) => const TodayScreen(),
    ),
    GoRoute(
      path: '/expense/add',
      builder: (context, state) => const AddEditExpenseScreen(),
    ),
    GoRoute(
      path: '/expense/edit',
      builder: (context, state) => AddEditExpenseScreen(expense: state.extra as Expense?),
    ),
    GoRoute(
      path: '/recurring',
      builder: (context, state) => const RecurringItemsScreen(),
    ),
    GoRoute(
      path: '/recurring/add',
      builder: (context, state) => const AddEditRecurringScreen(),
    ),
     GoRoute(
      path: '/recurring/edit',
      builder: (context, state) => AddEditRecurringScreen(item: state.extra as RecurringItem?),
    ),
  ],
);
