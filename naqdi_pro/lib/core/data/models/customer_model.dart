import 'package:equatable/equatable.dart';

class CustomerModel extends Equatable {
  final String id;
  final String name;
  final String? phone;
  final String? address;
  final double balance;
  final DateTime createdAt;

  const CustomerModel({
    required this.id,
    required this.name,
    this.phone,
    this.address,
    this.balance = 0,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'phone': phone,
    'address': address,
    'balance': balance,
    'createdAt': createdAt.toIso8601String(),
  };

  factory CustomerModel.fromMap(Map<String, dynamic> map) => CustomerModel(
    id: map['id'] as String,
    name: map['name'] as String,
    phone: map['phone'] as String?,
    address: map['address'] as String?,
    balance: (map['balance'] as num?)?.toDouble() ?? 0,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );

  CustomerModel copyWith({
    String? id,
    String? name,
    String? phone,
    String? address,
    double? balance,
    DateTime? createdAt,
  }) => CustomerModel(
    id: id ?? this.id,
    name: name ?? this.name,
    phone: phone ?? this.phone,
    address: address ?? this.address,
    balance: balance ?? this.balance,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [id, name, phone, balance];
}
