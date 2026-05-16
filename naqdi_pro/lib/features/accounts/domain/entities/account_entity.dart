import 'package:equatable/equatable.dart';

class AccountEntity extends Equatable {
  final String id;
  final String name;
  final String type;
  final double balance;
  final String? description;

  const AccountEntity({
    required this.id,
    required this.name,
    required this.type,
    this.balance = 0,
    this.description,
  });

  @override
  List<Object?> get props => [id, name, type, balance];
}
