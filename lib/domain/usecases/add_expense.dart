import '../entities/expense.dart';
import '../repositories/expense_repository.dart';

class AddExpense {
  final ExpenseRepository repo;
  AddExpense(this.repo);
  Future<int> call(Expense e) => repo.addExpense(e);
}