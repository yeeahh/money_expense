import 'package:money_expense/domain/repositories/expense_repository.dart';

class GetDashboardSummary {
  final ExpenseRepository repo;
  GetDashboardSummary(this.repo);
  call() => repo.getDashboardSummary();
}