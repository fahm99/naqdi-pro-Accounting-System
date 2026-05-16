import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../../../../../core/constants/hive_type_ids.dart';
import '../../../../../core/data/models/damaged_model.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/entities/damaged_entity.dart';
import '../../domain/repositories/damaged_repository.dart';

class DamagedRepositoryImpl implements DamagedRepository {
  @override
  Future<Either<Failure, List<DamagedEntity>>> getAll() async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.damaged);
      final items = box.values.map((v) {
        final m = DamagedModel.fromMap(jsonDecode(v) as Map<String, dynamic>);
        return DamagedEntity(id: m.id, productId: m.productId, productName: m.productName, quantity: m.quantity, lossAmount: m.lossAmount, reason: m.reason);
      }).toList();
      return Right(items);
    } catch (e) {
      return Left(HiveFailure('خطأ في تحميل التالف: $e'));
    }
  }

  @override
  Future<Either<Failure, DamagedEntity>> getById(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.damaged);
      final data = box.get(id);
      if (data == null) return const Left(NotFoundFailure('غير موجود'));
      final m = DamagedModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
      return Right(DamagedEntity(id: m.id, productId: m.productId, productName: m.productName, quantity: m.quantity, lossAmount: m.lossAmount, reason: m.reason));
    } catch (e) {
      return Left(HiveFailure('خطأ: $e'));
    }
  }

  @override
  Future<Either<Failure, DamagedEntity>> create(DamagedEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.damaged);
      final model = DamagedModel(id: const Uuid().v4(), productId: entity.productId, productName: entity.productName, quantity: entity.quantity, lossAmount: entity.lossAmount, reason: entity.reason, createdBy: '', createdAt: DateTime.now());
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(DamagedEntity(id: model.id, productId: model.productId, productName: model.productName, quantity: model.quantity, lossAmount: model.lossAmount, reason: model.reason));
    } catch (e) {
      return Left(HiveFailure('خطأ في تسجيل التالف: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    try { final box = await Hive.openBox<String>(HiveBoxNames.damaged); await box.delete(id); return const Right(null); }
    catch (e) { return Left(HiveFailure('خطأ: $e')); }
  }
}
