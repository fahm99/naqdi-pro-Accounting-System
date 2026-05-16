import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String username;
  final String fullName;
  final String role;
  final bool isActive;

  const UserEntity({
    required this.id,
    required this.username,
    required this.fullName,
    required this.role,
    this.isActive = true,
  });

  bool get isAdmin => role == 'admin';

  @override
  List<Object?> get props => [id, username, fullName, role, isActive];
}
