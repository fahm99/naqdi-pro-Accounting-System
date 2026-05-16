import 'package:equatable/equatable.dart';

class UserModel extends Equatable {
  final String id;
  final String username;
  final String password;
  final String fullName;
  final String role; // 'admin' or 'cashier'
  final bool isActive;
  final DateTime createdAt;

  const UserModel({
    required this.id,
    required this.username,
    required this.password,
    required this.fullName,
    this.role = 'cashier',
    this.isActive = true,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'username': username,
    'password': password,
    'fullName': fullName,
    'role': role,
    'isActive': isActive,
    'createdAt': createdAt.toIso8601String(),
  };

  factory UserModel.fromMap(Map<String, dynamic> map) => UserModel(
    id: map['id'] as String,
    username: map['username'] as String,
    password: map['password'] as String,
    fullName: map['fullName'] as String,
    role: map['role'] as String? ?? 'cashier',
    isActive: map['isActive'] as bool? ?? true,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );

  UserModel copyWith({
    String? id,
    String? username,
    String? password,
    String? fullName,
    String? role,
    bool? isActive,
    DateTime? createdAt,
  }) => UserModel(
    id: id ?? this.id,
    username: username ?? this.username,
    password: password ?? this.password,
    fullName: fullName ?? this.fullName,
    role: role ?? this.role,
    isActive: isActive ?? this.isActive,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [id, username, fullName, role, isActive];
}
