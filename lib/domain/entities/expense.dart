import 'package:equatable/equatable.dart';

class Expense extends Equatable {
  final int? id;
  final String title;
  final String category;
  final int amount;
  final DateTime createdAt;

  const Expense({
    this.id,
    required this.title,
    required this.category,
    required this.amount,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, title, category, amount, createdAt];
}