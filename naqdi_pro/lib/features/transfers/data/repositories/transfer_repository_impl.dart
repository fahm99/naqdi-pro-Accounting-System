import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../../../../../core/constants/hive_type_ids.dart';
import '../../../../../core/data/models/transfer_model.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/entities/transfer_entity.dart';
import '../../domain/repositories/transfer_repository.dart';

class TransferRepositoryImpl implements TransferRepository {
  @override
  Future<Either<Failure, List<TransferEntity>>> getAll() async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.transfers);
      final items = box.values.map((v) {
        final m = TransferModel.fromMap(jsonDecode(v) as Map<String, dynamic>);
        return TransferEntity(id: m.id, transferNumber: m.transferNumber, fromAccount: m.fromAccount, toAccount: m.toAccount, amount: m.amount, description: m.description);
      }).toList();
      return Right(items);
    } catch (e) {
      return Left(HiveFailure('خطأ في تحميل التحويلات: $e'));
    }
  }

  @override
  Future<Either<Failure, TransferEntity>> getById(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.transfers);
      final data = box.get(id);
      if (data == null) return const Left(NotFoundFailure('التحويل غير موجود'));
      final m = TransferModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
      return Right(TransferEntity(id: m.id, transferNumber: m.transferNumber, fromAccount: m.fromAccount, toAccount: m.toAccount, amount: m.amount, description: m.description));
    } catch (e) {
      return Left(HiveFailure('خطأ: $e'));
    }
  }

  @override
  Future<Either<Failure, TransferEntity>> create(TransferEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.transfers);
      final model = TransferModel(id: const Uuid().v4(), transferNumber: entity.transferNumber, fromAccount: entity.fromAccount, toAccount: entity.toAccount, amount: entity.amount, description: entity.description, createdBy: '', createdAt: DateTime.now());
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(TransferEntity(id: model.id, transferNumber: model.transferNumber, fromAccount: model.fromAccount, toAccount: model.toAccount, amount: model.amount, description: model.description));
    } catch (e) {
      return Left(HiveFailure('خطأ في إنشاء التحويل: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    try { final box = await Hive.openBox<String>(HiveBoxNames.transfers); await box.delete(id); return const Right(null); }
    catch (e) { return Left(HiveFailure('خطأ: $e')); }
  }
}
