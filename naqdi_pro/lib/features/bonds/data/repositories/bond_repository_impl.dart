import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../../../../../core/constants/hive_type_ids.dart';
import '../../../../../core/data/models/bond_model.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/entities/bond_entity.dart';
import '../../domain/repositories/bond_repository.dart';

class BondRepositoryImpl implements BondRepository {
  @override
  Future<Either<Failure, List<BondEntity>>> getAll() async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.bonds);
      final items = box.values.map((v) {
        final m = BondModel.fromMap(jsonDecode(v) as Map<String, dynamic>);
        return BondEntity(id: m.id, bondNumber: m.bondNumber, type: m.type, customerId: m.customerId, customerName: m.customerName, amount: m.amount, paid: m.paid, remaining: m.remaining, dueDate: m.dueDate, status: m.status, notes: m.notes);
      }).toList();
      items.sort((a, b) => b.dueDate.compareTo(a.dueDate));
      return Right(items);
    } catch (e) {
      return Left(HiveFailure('خطأ في تحميل السندات: $e'));
    }
  }

  @override
  Future<Either<Failure, BondEntity>> getById(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.bonds);
      final data = box.get(id);
      if (data == null) return const Left(NotFoundFailure('السند غير موجود'));
      final m = BondModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
      return Right(BondEntity(id: m.id, bondNumber: m.bondNumber, type: m.type, customerId: m.customerId, customerName: m.customerName, amount: m.amount, paid: m.paid, remaining: m.remaining, dueDate: m.dueDate, status: m.status, notes: m.notes));
    } catch (e) {
      return Left(HiveFailure('خطأ: $e'));
    }
  }

  @override
  Future<Either<Failure, BondEntity>> create(BondEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.bonds);
      final model = BondModel(id: const Uuid().v4(), bondNumber: entity.bondNumber, type: entity.type, customerId: entity.customerId, customerName: entity.customerName, amount: entity.amount, paid: entity.paid, remaining: entity.remaining, dueDate: entity.dueDate, status: entity.status, notes: entity.notes, createdBy: '', createdAt: DateTime.now());
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(BondEntity(id: model.id, bondNumber: model.bondNumber, type: model.type, customerId: model.customerId, customerName: model.customerName, amount: model.amount, paid: model.paid, remaining: model.remaining, dueDate: model.dueDate, status: model.status, notes: model.notes));
    } catch (e) {
      return Left(HiveFailure('خطأ في إنشاء السند: $e'));
    }
  }

  @override
  Future<Either<Failure, BondEntity>> update(BondEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.bonds);
      final existing = box.get(entity.id);
      if (existing == null) return const Left(NotFoundFailure('السند غير موجود'));
      final old = BondModel.fromMap(jsonDecode(existing) as Map<String, dynamic>);
      final model = BondModel(id: entity.id, bondNumber: entity.bondNumber, type: entity.type, customerId: entity.customerId, customerName: entity.customerName, amount: entity.amount, paid: entity.paid, remaining: entity.remaining, dueDate: entity.dueDate, status: entity.status, notes: entity.notes, createdBy: old.createdBy, createdAt: old.createdAt);
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(BondEntity(id: model.id, bondNumber: model.bondNumber, type: model.type, customerId: model.customerId, customerName: model.customerName, amount: model.amount, paid: model.paid, remaining: model.remaining, dueDate: model.dueDate, status: model.status, notes: model.notes));
    } catch (e) {
      return Left(HiveFailure('خطأ في تحديث السند: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    try { final box = await Hive.openBox<String>(HiveBoxNames.bonds); await box.delete(id); return const Right(null); }
    catch (e) { return Left(HiveFailure('خطأ: $e')); }
  }
}
