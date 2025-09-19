import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:money_expense/domain/entities/expense.dart';
import 'package:money_expense/domain/usecases/add_expense.dart';
import '../../domain/repositories/expense_repository.dart';
import '../../domain/usecases/get_dashboard_summary.dart';
import '../../domain/usecases/get_expenses_grouped.dart';

part 'home_event.dart';

part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetDashboardSummary getSummary;
  final GetExpensesGrouped getGrouped;
  final AddExpense addExpense;

  HomeBloc({
    required this.getSummary,
    required this.getGrouped,
    required this.addExpense,
  }) : super(const HomeState.loading()) {
    on<HomeStarted>((event, emit) async => _loadData(emit));

    on<AddNewExpense>((event, emit) async {
      await addExpense(Expense(
        title: event.title,
        category: event.category,
        amount: event.amount,
        createdAt: event.createdAt,
      ));
      await _loadData(emit);
    });
  }

  Future<void> _loadData(Emitter<HomeState> emit) async {
    emit(const HomeState.loading());
    final summary = await getSummary();
    final grouped = await getGrouped();
    emit(HomeState.loaded(
      totalToday: summary.totalToday,
      totalThisMonth: summary.totalThisMonth,
      categories: summary.categories,
      today: grouped.today,
      yesterday: grouped.yesterday,
    ));
  }
}

