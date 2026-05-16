import 'package:equatable/equatable.dart';

class ExpenseEntity extends Equatable {
  final String id;
  final String expenseNumber;
  final String category;
  final double amount;
  final String? description;

  const ExpenseEntity({
    required this.id,
    required this.expenseNumber,
    required this.category,
    required this.amount,
    this.description,
  });

  @override
  List<Object?> get props => [id, expenseNumber, category, amount];
}
