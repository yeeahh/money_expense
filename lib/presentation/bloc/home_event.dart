part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();
  @override
  List<Object?> get props => [];
}

class HomeStarted extends HomeEvent {
  const HomeStarted();
}

class AddNewExpense extends HomeEvent {
  final String title;
  final String category;
  final int amount;
  final DateTime createdAt;

  const AddNewExpense({
    required this.title,
    required this.category,
    required this.amount,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [title, category, amount, createdAt];
}