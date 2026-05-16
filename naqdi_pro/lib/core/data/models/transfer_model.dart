import 'package:equatable/equatable.dart';

class TransferModel extends Equatable {
  final String id;
  final String transferNumber;
  final String fromAccount;
  final String toAccount;
  final double amount;
  final String? description;
  final String createdBy;
  final DateTime createdAt;

  const TransferModel({
    required this.id,
    required this.transferNumber,
    required this.fromAccount,
    required this.toAccount,
    required this.amount,
    this.description,
    required this.createdBy,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'transferNumber': transferNumber,
    'fromAccount': fromAccount,
    'toAccount': toAccount,
    'amount': amount,
    'description': description,
    'createdBy': createdBy,
    'createdAt': createdAt.toIso8601String(),
  };

  factory TransferModel.fromMap(Map<String, dynamic> map) => TransferModel(
    id: map['id'] as String,
    transferNumber: map['transferNumber'] as String,
    fromAccount: map['fromAccount'] as String,
    toAccount: map['toAccount'] as String,
    amount: (map['amount'] as num).toDouble(),
    description: map['description'] as String?,
    createdBy: map['createdBy'] as String,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );

  TransferModel copyWith({
    String? id,
    String? transferNumber,
    String? fromAccount,
    String? toAccount,
    double? amount,
    String? description,
    String? createdBy,
    DateTime? createdAt,
  }) => TransferModel(
    id: id ?? this.id,
    transferNumber: transferNumber ?? this.transferNumber,
    fromAccount: fromAccount ?? this.fromAccount,
    toAccount: toAccount ?? this.toAccount,
    amount: amount ?? this.amount,
    description: description ?? this.description,
    createdBy: createdBy ?? this.createdBy,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [id, transferNumber, fromAccount, toAccount, amount];
}
