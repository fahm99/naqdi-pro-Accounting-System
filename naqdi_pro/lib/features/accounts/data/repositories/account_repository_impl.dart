import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../../../../../core/constants/hive_type_ids.dart';
import '../../../../../core/data/models/account_model.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/entities/account_entity.dart';
import '../../domain/repositories/account_repository.dart';

class AccountRepositoryImpl implements AccountRepository {
  @override
  Future<Either<Failure, List<AccountEntity>>> getAll() async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.accounts);
      final items = box.values.map((v) {
        final m = AccountModel.fromMap(jsonDecode(v) as Map<String, dynamic>);
        return AccountEntity(id: m.id, name: m.name, type: m.type, balance: m.balance, description: m.description);
      }).toList();
      return Right(items);
    } catch (e) {
      return Left(HiveFailure('خطأ في تحميل الحسابات: $e'));
    }
  }

  @override
  Future<Either<Failure, AccountEntity>> getById(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.accounts);
      final data = box.get(id);
      if (data == null) return const Left(NotFoundFailure('الحساب غير موجود'));
      final m = AccountModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
      return Right(AccountEntity(id: m.id, name: m.name, type: m.type, balance: m.balance, description: m.description));
    } catch (e) {
      return Left(HiveFailure('خطأ: $e'));
    }
  }

  @override
  Future<Either<Failure, AccountEntity>> create(AccountEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.accounts);
      final model = AccountModel(id: const Uuid().v4(), name: entity.name, type: entity.type, balance: entity.balance, description: entity.description, createdAt: DateTime.now());
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(AccountEntity(id: model.id, name: model.name, type: model.type, balance: model.balance, description: model.description));
    } catch (e) {
      return Left(HiveFailure('خطأ في إنشاء الحساب: $e'));
    }
  }

  @override
  Future<Either<Failure, AccountEntity>> update(AccountEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.accounts);
      final existing = box.get(entity.id);
      if (existing == null) return const Left(NotFoundFailure('الحساب غير موجود'));
      final old = AccountModel.fromMap(jsonDecode(existing) as Map<String, dynamic>);
      final model = AccountModel(id: entity.id, name: entity.name, type: entity.type, balance: entity.balance, description: entity.description, createdAt: old.createdAt);
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(AccountEntity(id: model.id, name: model.name, type: model.type, balance: model.balance, description: model.description));
    } catch (e) {
      return Left(HiveFailure('خطأ في تحديث الحساب: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    try { final box = await Hive.openBox<String>(HiveBoxNames.accounts); await box.delete(id); return const Right(null); }
    catch (e) { return Left(HiveFailure('خطأ: $e')); }
  }
}
