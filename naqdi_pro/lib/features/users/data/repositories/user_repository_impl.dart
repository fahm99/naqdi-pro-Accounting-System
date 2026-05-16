import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../../../../../core/constants/hive_type_ids.dart';
import '../../../../../core/data/models/user_model.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  @override
  Future<Either<Failure, List<UserEntity>>> getAll() async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.users);
      final users = box.values.map((v) {
        final m = UserModel.fromMap(jsonDecode(v) as Map<String, dynamic>);
        return UserEntity(id: m.id, username: m.username, fullName: m.fullName, role: m.role, isActive: m.isActive);
      }).toList();
      return Right(users);
    } catch (e) {
      return Left(HiveFailure('خطأ في تحميل المستخدمين: $e'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> getById(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.users);
      final data = box.get(id);
      if (data == null) return const Left(NotFoundFailure('المستخدم غير موجود'));
      final m = UserModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
      return Right(UserEntity(id: m.id, username: m.username, fullName: m.fullName, role: m.role, isActive: m.isActive));
    } catch (e) {
      return Left(HiveFailure('خطأ: $e'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> create(UserEntity entity, String password) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.users);
      final model = UserModel(id: const Uuid().v4(), username: entity.username, password: password, fullName: entity.fullName, role: entity.role, isActive: entity.isActive, createdAt: DateTime.now());
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(UserEntity(id: model.id, username: model.username, fullName: model.fullName, role: model.role, isActive: model.isActive));
    } catch (e) {
      return Left(HiveFailure('خطأ في إنشاء المستخدم: $e'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> update(UserEntity entity, String? password) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.users);
      final existing = box.get(entity.id);
      if (existing == null) return const Left(NotFoundFailure('المستخدم غير موجود'));
      final old = UserModel.fromMap(jsonDecode(existing) as Map<String, dynamic>);
      final model = UserModel(id: entity.id, username: entity.username, password: password ?? old.password, fullName: entity.fullName, role: entity.role, isActive: entity.isActive, createdAt: old.createdAt);
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(UserEntity(id: model.id, username: model.username, fullName: model.fullName, role: model.role, isActive: model.isActive));
    } catch (e) {
      return Left(HiveFailure('خطأ في تحديث المستخدم: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.users);
      await box.delete(id);
      return const Right(null);
    } catch (e) {
      return Left(HiveFailure('خطأ في حذف المستخدم: $e'));
    }
  }
}
