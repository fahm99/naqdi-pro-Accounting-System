import 'package:equatable/equatable.dart';

class BondEntity extends Equatable {
  final String id;
  final String bondNumber;
  final String type;
  final String? customerId;
  final String? customerName;
  final double amount;
  final double paid;
  final double remaining;
  final String dueDate;
  final String status;
  final String? notes;

  const BondEntity({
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
  });

  @override
  List<Object?> get props => [id, bondNumber, type, amount, status];
}
