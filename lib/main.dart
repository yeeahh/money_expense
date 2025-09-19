import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_expense/data/datasource/expense_db.dart';
import 'package:money_expense/domain/usecases/add_expense.dart';
import 'package:money_expense/domain/usecases/get_dashboard_summary.dart';
import 'package:money_expense/domain/usecases/get_expenses_grouped.dart';
import 'package:money_expense/presentation/bloc/home_bloc.dart';
import 'package:money_expense/presentation/pages/home_page.dart';
import 'data/repositories/expense_repository_impl.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final repo = ExpenseRepositoryImpl(ExpenseDb());
  runApp(MyApp(repo: repo));
}

class MyApp extends StatelessWidget {
  final ExpenseRepositoryImpl repo;

  const MyApp({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (_) => HomeBloc(
            getSummary: GetDashboardSummary(repo),
            getGrouped: GetExpensesGrouped(repo),
            addExpense: AddExpense(repo),
          )..add(const HomeStarted()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true),
        home: const HomePage(),
      ),
    );
  }
}
