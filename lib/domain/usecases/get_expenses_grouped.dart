import 'package:money_expense/domain/repositories/expense_repository.dart';

class GetExpensesGrouped {
  final ExpenseRepository repo;
  GetExpensesGrouped(this.repo);
  call() => repo.getExpensesGroupedByTodayAndYesterday();
}