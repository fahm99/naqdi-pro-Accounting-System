import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../../../../../core/constants/hive_type_ids.dart';
import '../../../../../core/data/models/sale_model.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/entities/sale_entity.dart';
import '../../domain/repositories/sale_repository.dart';

class SaleRepositoryImpl implements SaleRepository {
  SaleItemEntity _toEntity(SaleItem m) => SaleItemEntity(productId: m.productId, productName: m.productName, quantity: m.quantity, unitPrice: m.unitPrice, total: m.total);

  @override
  Future<Either<Failure, List<SaleEntity>>> getAll() async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.sales);
      final items = box.values.map((v) {
        final m = SaleModel.fromMap(jsonDecode(v) as Map<String, dynamic>);
        return SaleEntity(id: m.id, invoiceNumber: m.invoiceNumber, customerId: m.customerId, customerName: m.customerName, items: m.items.map(_toEntity).toList(), subtotal: m.subtotal, discount: m.discount, total: m.total, paid: m.paid, remaining: m.remaining, paymentMethod: m.paymentMethod, status: m.status, notes: m.notes, createdBy: m.createdBy, createdAt: m.createdAt);
      }).toList();
      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return Right(items);
    } catch (e) {
      return Left(HiveFailure('خطأ في تحميل المبيعات: $e'));
    }
  }

  @override
  Future<Either<Failure, SaleEntity>> getById(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.sales);
      final data = box.get(id);
      if (data == null) return const Left(NotFoundFailure('فاتورة غير موجودة'));
      final m = SaleModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
      return Right(SaleEntity(id: m.id, invoiceNumber: m.invoiceNumber, customerId: m.customerId, customerName: m.customerName, items: m.items.map(_toEntity).toList(), subtotal: m.subtotal, discount: m.discount, total: m.total, paid: m.paid, remaining: m.remaining, paymentMethod: m.paymentMethod, status: m.status, notes: m.notes, createdBy: m.createdBy, createdAt: m.createdAt));
    } catch (e) {
      return Left(HiveFailure('خطأ: $e'));
    }
  }

  @override
  Future<Either<Failure, SaleEntity>> create(SaleEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.sales);
      final model = SaleModel(id: const Uuid().v4(), invoiceNumber: entity.invoiceNumber, customerId: entity.customerId, customerName: entity.customerName, items: entity.items.map((e) => SaleItem(productId: e.productId, productName: e.productName, quantity: e.quantity, unitPrice: e.unitPrice, total: e.total)).toList(), subtotal: entity.subtotal, discount: entity.discount, total: entity.total, paid: entity.paid, remaining: entity.remaining, paymentMethod: entity.paymentMethod, status: entity.status, notes: entity.notes, createdBy: entity.createdBy, createdAt: DateTime.now());
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(SaleEntity(id: model.id, invoiceNumber: model.invoiceNumber, customerId: model.customerId, customerName: model.customerName, items: model.items.map(_toEntity).toList(), subtotal: model.subtotal, discount: model.discount, total: model.total, paid: model.paid, remaining: model.remaining, paymentMethod: model.paymentMethod, status: model.status, notes: model.notes, createdBy: model.createdBy, createdAt: model.createdAt));
    } catch (e) {
      return Left(HiveFailure('خطأ في إنشاء الفاتورة: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    try { final box = await Hive.openBox<String>(HiveBoxNames.sales); await box.delete(id); return const Right(null); }
    catch (e) { return Left(HiveFailure('خطأ: $e')); }
  }
}
