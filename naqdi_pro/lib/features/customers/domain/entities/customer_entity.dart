import 'package:equatable/equatable.dart';

class CustomerEntity extends Equatable {
  final String id;
  final String name;
  final String? phone;
  final String? address;
  final double balance;

  const CustomerEntity({
    required this.id,
    required this.name,
    this.phone,
    this.address,
    this.balance = 0,
  });

  @override
  List<Object?> get props => [id, name, phone, balance];
}
