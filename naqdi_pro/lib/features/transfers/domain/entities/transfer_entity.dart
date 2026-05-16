import 'package:equatable/equatable.dart';

class TransferEntity extends Equatable {
  final String id;
  final String transferNumber;
  final String fromAccount;
  final String toAccount;
  final double amount;
  final String? description;

  const TransferEntity({
    required this.id,
    required this.transferNumber,
    required this.fromAccount,
    required this.toAccount,
    required this.amount,
    this.description,
  });

  @override
  List<Object?> get props => [id, transferNumber, fromAccount, toAccount, amount];
}
