import 'package:equatable/equatable.dart';

class BondModel extends Equatable {
  final String id;
  final String bondNumber;
  final String type; // 'receivable', 'payable'
  final String? customerId;
  final String? customerName;
  final double amount;
  final double paid;
  final double remaining;
  final String dueDate;
  final String status; // 'active', 'partial', 'settled', 'overdue'
  final String? notes;
  final String createdBy;
  final DateTime createdAt;

  const BondModel({
    required this.id,
    required this.bondNumber,
    required this.type,
    this.customerId,
    this.customerName,
    required this.amount,
    this.paid = 0,
    this.remaining = 0,
    required this.dueDate,
    this.status = 'active',
    this.notes,
    required this.createdBy,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'bondNumber': bondNumber,
    'type': type,
    'customerId': customerId,
    'customerName': customerName,
    'amount': amount,
    'paid': paid,
    'remaining': remaining,
    'dueDate': dueDate,
    'status': status,
    'notes': notes,
    'createdBy': createdBy,
    'createdAt': createdAt.toIso8601String(),
  };

  factory BondModel.fromMap(Map<String, dynamic> map) => BondModel(
    id: map['id'] as String,
    bondNumber: map['bondNumber'] as String,
    type: map['type'] as String,
    customerId: map['customerId'] as String?,
    customerName: map['customerName'] as String?,
    amount: (map['amount'] as num).toDouble(),
    paid: (map['paid'] as num?)?.toDouble() ?? 0,
    remaining: (map['remaining'] as num?)?.toDouble() ?? 0,
    dueDate: map['dueDate'] as String,
    status: map['status'] as String? ?? 'active',
    notes: map['notes'] as String?,
    createdBy: map['createdBy'] as String,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );

  BondModel copyWith({
    String? id,
    String? bondNumber,
    String? type,
    String? customerId,
    String? customerName,
    double? amount,
    double? paid,
    double? remaining,
    String? dueDate,
    String? status,
    String? notes,
    String? createdBy,
    DateTime? createdAt,
  }) => BondModel(
    id: id ?? this.id,
    bondNumber: bondNumber ?? this.bondNumber,
    type: type ?? this.type,
    customerId: customerId ?? this.customerId,
    customerName: customerName ?? this.customerName,
    amount: amount ?? this.amount,
    paid: paid ?? this.paid,
    remaining: remaining ?? this.remaining,
    dueDate: dueDate ?? this.dueDate,
    status: status ?? this.status,
    notes: notes ?? this.notes,
    createdBy: createdBy ?? this.createdBy,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [id, bondNumber, type, amount, status];
}
