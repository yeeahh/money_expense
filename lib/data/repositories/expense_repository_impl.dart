import 'package:money_expense/data/datasource/expense_db.dart';

import '../../domain/repositories/expense_repository.dart';
import '../../domain/entities/expense.dart';
import '../models/expense_model.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpenseDb db;
  ExpenseRepositoryImpl(this.db);

  @override
  Future<int> addExpense(Expense expense) =>
      db.insertExpense(ExpenseModel(
        title: expense.title,
        category: expense.category,
        amount: expense.amount,
        createdAt: expense.createdAt,
      ));

  @override
  Future<DashboardSummary> getDashboardSummary() async {
    final today = await db.totalToday();
    final month = await db.totalThisMonth();
    final cats = await db.categoryTotalsThisMonth();
    return DashboardSummary(
      totalToday: today,
      totalThisMonth: month,
      categories: cats.map((m) => CategoryTotal(m['category'] as String, (m['total'] as int?) ?? 0)).toList(),
    );
  }

  @override
  Future<DayBuckets> getExpensesGroupedByTodayAndYesterday() async {
    final now = DateTime.now();
    final today = await db.listByDate(now);
    final yesterday = await db.listByDate(now.subtract(const Duration(days: 1)));
    return DayBuckets(today: today, yesterday: yesterday);
  }
}