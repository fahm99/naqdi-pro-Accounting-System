import 'package:equatable/equatable.dart';

class AccountModel extends Equatable {
  final String id;
  final String name;
  final String type; // 'cash', 'bank', 'safe', 'other'
  final double balance;
  final String? description;
  final DateTime createdAt;

  const AccountModel({
    required this.id,
    required this.name,
    required this.type,
    this.balance = 0,
    this.description,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'type': type,
    'balance': balance,
    'description': description,
    'createdAt': createdAt.toIso8601String(),
  };

  factory AccountModel.fromMap(Map<String, dynamic> map) => AccountModel(
    id: map['id'] as String,
    name: map['name'] as String,
    type: map['type'] as String,
    balance: (map['balance'] as num?)?.toDouble() ?? 0,
    description: map['description'] as String?,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );

  AccountModel copyWith({
    String? id,
    String? name,
    String? type,
    double? balance,
    String? description,
    DateTime? createdAt,
  }) => AccountModel(
    id: id ?? this.id,
    name: name ?? this.name,
    type: type ?? this.type,
    balance: balance ?? this.balance,
    description: description ?? this.description,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [id, name, type, balance];
}
