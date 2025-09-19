part of 'home_bloc.dart';

class HomeState extends Equatable {
  final bool isLoading;
  final String? message;

  final int totalToday;
  final int totalThisMonth;
  final List<CategoryTotal> categories;
  final List<dynamic> today;
  final List<dynamic> yesterday;

  const HomeState({
    required this.isLoading,
    this.message,
    this.totalToday = 0,
    this.totalThisMonth = 0,
    this.categories = const [],
    this.today = const [],
    this.yesterday = const [],
  });

  const HomeState.loading() : this(isLoading: true);

  factory HomeState.loaded({
    required int totalToday,
    required int totalThisMonth,
    required List<CategoryTotal> categories,
    required List<dynamic> today,
    required List<dynamic> yesterday,
  }) => HomeState(
    isLoading: false,
    totalToday: totalToday,
    totalThisMonth: totalThisMonth,
    categories: categories,
    today: today,
    yesterday: yesterday,
  );

  factory HomeState.error(String msg) => HomeState(isLoading: false, message: msg);

  @override
  List<Object?> get props =>
      [isLoading, message, totalToday, totalThisMonth, categories, today, yesterday];
}