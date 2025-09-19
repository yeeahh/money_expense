import '../entities/expense.dart';

class DayBuckets {
  final List<Expense> today;
  final List<Expense> yesterday;
  DayBuckets({required this.today, required this.yesterday});
}

class DashboardSummary {
  final int totalToday;
  final int totalThisMonth;
  final List<CategoryTotal> categories;
  DashboardSummary({
    required this.totalToday,
    required this.totalThisMonth,
    required this.categories,
  });
}

class CategoryTotal {
  final String name;
  final int total;
  CategoryTotal(this.name, this.total);
}

abstract class ExpenseRepository {
  Future<int> addExpense(Expense expense);
  Future<DashboardSummary> getDashboardSummary();
  Future<DayBuckets> getExpensesGroupedByTodayAndYesterday();
}