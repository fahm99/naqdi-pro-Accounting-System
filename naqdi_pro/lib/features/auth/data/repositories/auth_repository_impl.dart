import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import '../../../../core/constants/hive_type_ids.dart';
import '../../../../core/data/models/user_model.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<Either<Failure, User>> login(String username, String password) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.auth);
      final usersBox = await Hive.openBox<String>(HiveBoxNames.users);

      if (usersBox.isEmpty) {
        if (username == 'admin' && password == 'admin') {
          await box.put('userId', 'admin-default');
          await box.put('role', 'admin');
          await box.put('username', 'admin');
          return const Right(User(id: 'admin-default', username: 'admin', fullName: 'المدير', role: 'admin'));
        }
        return const Left(AuthFailure('اسم المستخدم أو كلمة المرور غير صحيحة'));
      }

      for (final key in usersBox.keys) {
        final userMap = jsonDecode(usersBox.get(key) ?? '');
        final userModel = UserModel.fromMap(userMap as Map<String, dynamic>);
        if (userModel.username == username) {
          if (!userModel.isActive) {
            return const Left(AuthFailure('هذا الحساب غير نشط'));
          }
          if (userModel.password == password) {
            await box.put('userId', userModel.id);
            await box.put('role', userModel.role);
            await box.put('username', userModel.username);
            return Right(User(
              id: userModel.id,
              username: userModel.username,
              fullName: userModel.fullName,
              role: userModel.role,
              isActive: userModel.isActive,
            ));
          }
          return const Left(AuthFailure('كلمة المرور غير صحيحة'));
        }
      }
      return const Left(AuthFailure('اسم المستخدم أو كلمة المرور غير صحيحة'));
    } catch (e) {
      return Left(AuthFailure('خطأ في تسجيل الدخول: $e'));
    }
  }

  @override
  Future<Either<Failure, User>> getCurrentUser() async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.auth);
      final userId = box.get('userId');
      final role = box.get('role');
      final username = box.get('username');
      if (userId == null || role == null || username == null) {
        return const Left(AuthFailure('لا يوجد مستخدم حالي'));
      }
      return Right(User(id: userId, username: username, fullName: username == 'admin' ? 'المدير' : username, role: role));
    } catch (e) {
      return const Left(AuthFailure('خطأ في قراءة بيانات المستخدم'));
    }
  }

  @override
  Future<void> logout() async {
    final box = await Hive.openBox<String>(HiveBoxNames.auth);
    await box.clear();
  }

  @override
  Future<bool> isLoggedIn() async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.auth);
      return box.get('userId') != null;
    } catch (_) {
      return false;
    }
  }
}
