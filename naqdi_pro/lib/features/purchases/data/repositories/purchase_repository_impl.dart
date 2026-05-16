import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../../../../../core/constants/hive_type_ids.dart';
import '../../../../../core/data/models/purchase_model.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/entities/purchase_entity.dart';
import '../../domain/repositories/purchase_repository.dart';

class PurchaseRepositoryImpl implements PurchaseRepository {
  PurchaseItemEntity _toEntity(PurchaseItem m) => PurchaseItemEntity(productId: m.productId, productName: m.productName, quantity: m.quantity, unitPrice: m.unitPrice, total: m.total);

  @override
  Future<Either<Failure, List<PurchaseEntity>>> getAll() async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.purchases);
      final items = box.values.map((v) {
        final m = PurchaseModel.fromMap(jsonDecode(v) as Map<String, dynamic>);
        return PurchaseEntity(id: m.id, invoiceNumber: m.invoiceNumber, supplierName: m.supplierName, items: m.items.map(_toEntity).toList(), subtotal: m.subtotal, discount: m.discount, total: m.total, paid: m.paid, remaining: m.remaining, status: m.status, notes: m.notes, createdBy: m.createdBy, createdAt: m.createdAt);
      }).toList();
      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return Right(items);
    } catch (e) {
      return Left(HiveFailure('خطأ في تحميل المشتريات: $e'));
    }
  }

  @override
  Future<Either<Failure, PurchaseEntity>> getById(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.purchases);
      final data = box.get(id);
      if (data == null) return const Left(NotFoundFailure('فاتورة غير موجودة'));
      final m = PurchaseModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
      return Right(PurchaseEntity(id: m.id, invoiceNumber: m.invoiceNumber, supplierName: m.supplierName, items: m.items.map(_toEntity).toList(), subtotal: m.subtotal, discount: m.discount, total: m.total, paid: m.paid, remaining: m.remaining, status: m.status, notes: m.notes, createdBy: m.createdBy, createdAt: m.createdAt));
    } catch (e) {
      return Left(HiveFailure('خطأ: $e'));
    }
  }

  @override
  Future<Either<Failure, PurchaseEntity>> create(PurchaseEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.purchases);
      final model = PurchaseModel(id: const Uuid().v4(), invoiceNumber: entity.invoiceNumber, supplierName: entity.supplierName, items: entity.items.map((e) => PurchaseItem(productId: e.productId, productName: e.productName, quantity: e.quantity, unitPrice: e.unitPrice, total: e.total)).toList(), subtotal: entity.subtotal, discount: entity.discount, total: entity.total, paid: entity.paid, remaining: entity.remaining, status: entity.status, notes: entity.notes, createdBy: entity.createdBy, createdAt: DateTime.now());
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(PurchaseEntity(id: model.id, invoiceNumber: model.invoiceNumber, supplierName: model.supplierName, items: model.items.map(_toEntity).toList(), subtotal: model.subtotal, discount: model.discount, total: model.total, paid: model.paid, remaining: model.remaining, status: model.status, notes: model.notes, createdBy: model.createdBy, createdAt: model.createdAt));
    } catch (e) {
      return Left(HiveFailure('خطأ في إنشاء فاتورة المشتريات: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    try { final box = await Hive.openBox<String>(HiveBoxNames.purchases); await box.delete(id); return const Right(null); }
    catch (e) { return Left(HiveFailure('خطأ: $e')); }
  }
}
