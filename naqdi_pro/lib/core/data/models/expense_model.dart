import 'package:equatable/equatable.dart';

class ExpenseModel extends Equatable {
  final String id;
  final String expenseNumber;
  final String category;
  final double amount;
  final String? description;
  final String createdBy;
  final DateTime createdAt;

  const ExpenseModel({
    required this.id,
    required this.expenseNumber,
    required this.category,
    required this.amount,
    this.description,
    required this.createdBy,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'expenseNumber': expenseNumber,
    'category': category,
    'amount': amount,
    'description': description,
    'createdBy': createdBy,
    'createdAt': createdAt.toIso8601String(),
  };

  factory ExpenseModel.fromMap(Map<String, dynamic> map) => ExpenseModel(
    id: map['id'] as String,
    expenseNumber: map['expenseNumber'] as String,
    category: map['category'] as String,
    amount: (map['amount'] as num).toDouble(),
    description: map['description'] as String?,
    createdBy: map['createdBy'] as String,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );

  ExpenseModel copyWith({
    String? id,
    String? expenseNumber,
    String? category,
    double? amount,
    String? description,
    String? createdBy,
    DateTime? createdAt,
  }) => ExpenseModel(
    id: id ?? this.id,
    expenseNumber: expenseNumber ?? this.expenseNumber,
    category: category ?? this.category,
    amount: amount ?? this.amount,
    description: description ?? this.description,
    createdBy: createdBy ?? this.createdBy,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [id, expenseNumber, category, amount];
}
