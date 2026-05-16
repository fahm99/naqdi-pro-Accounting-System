import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../../../../../core/constants/hive_type_ids.dart';
import '../../../../../core/data/models/expense_model.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/entities/expense_entity.dart';
import '../../domain/repositories/expense_repository.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  @override
  Future<Either<Failure, List<ExpenseEntity>>> getAll() async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.expenses);
      final items = box.values.map((v) {
        final m = ExpenseModel.fromMap(jsonDecode(v) as Map<String, dynamic>);
        return ExpenseEntity(id: m.id, expenseNumber: m.expenseNumber, category: m.category, amount: m.amount, description: m.description);
      }).toList();
      items.sort((a, b) => b.expenseNumber.compareTo(a.expenseNumber));
      return Right(items);
    } catch (e) {
      return Left(HiveFailure('خطأ في تحميل المصروفات: $e'));
    }
  }

  @override
  Future<Either<Failure, ExpenseEntity>> getById(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.expenses);
      final data = box.get(id);
      if (data == null) return const Left(NotFoundFailure('المصروف غير موجود'));
      final m = ExpenseModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
      return Right(ExpenseEntity(id: m.id, expenseNumber: m.expenseNumber, category: m.category, amount: m.amount, description: m.description));
    } catch (e) {
      return Left(HiveFailure('خطأ: $e'));
    }
  }

  @override
  Future<Either<Failure, ExpenseEntity>> create(ExpenseEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.expenses);
      final model = ExpenseModel(id: const Uuid().v4(), expenseNumber: entity.expenseNumber, category: entity.category, amount: entity.amount, description: entity.description, createdBy: '', createdAt: DateTime.now());
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(ExpenseEntity(id: model.id, expenseNumber: model.expenseNumber, category: model.category, amount: model.amount, description: model.description));
    } catch (e) {
      return Left(HiveFailure('خطأ في إنشاء المصروف: $e'));
    }
  }

  @override
  Future<Either<Failure, ExpenseEntity>> update(ExpenseEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.expenses);
      final existing = box.get(entity.id);
      if (existing == null) return const Left(NotFoundFailure('المصروف غير موجود'));
      final old = ExpenseModel.fromMap(jsonDecode(existing) as Map<String, dynamic>);
      final model = ExpenseModel(id: entity.id, expenseNumber: entity.expenseNumber, category: entity.category, amount: entity.amount, description: entity.description, createdBy: old.createdBy, createdAt: old.createdAt);
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(ExpenseEntity(id: model.id, expenseNumber: model.expenseNumber, category: model.category, amount: model.amount, description: model.description));
    } catch (e) {
      return Left(HiveFailure('خطأ في تحديث المصروف: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    try { final box = await Hive.openBox<String>(HiveBoxNames.expenses); await box.delete(id); return const Right(null); }
    catch (e) { return Left(HiveFailure('خطأ: $e')); }
  }
}
