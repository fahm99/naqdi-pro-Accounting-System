import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../../../../../core/constants/hive_type_ids.dart';
import '../../../../../core/data/models/product_model.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  @override
  Future<Either<Failure, List<ProductEntity>>> getAll() async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.products);
      final items = box.values.map((v) {
        final m = ProductModel.fromMap(jsonDecode(v) as Map<String, dynamic>);
        return ProductEntity(id: m.id, name: m.name, category: m.category, purchasePrice: m.purchasePrice, salePrice: m.salePrice, stock: m.stock, description: m.description);
      }).toList();
      return Right(items);
    } catch (e) {
      return Left(HiveFailure('خطأ في تحميل المنتجات: $e'));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> getById(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.products);
      final data = box.get(id);
      if (data == null) return const Left(NotFoundFailure('المنتج غير موجود'));
      final m = ProductModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
      return Right(ProductEntity(id: m.id, name: m.name, category: m.category, purchasePrice: m.purchasePrice, salePrice: m.salePrice, stock: m.stock, description: m.description));
    } catch (e) {
      return Left(HiveFailure('خطأ: $e'));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> create(ProductEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.products);
      final model = ProductModel(id: const Uuid().v4(), name: entity.name, category: entity.category, purchasePrice: entity.purchasePrice, salePrice: entity.salePrice, stock: entity.stock, description: entity.description, createdAt: DateTime.now());
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(ProductEntity(id: model.id, name: model.name, category: model.category, purchasePrice: model.purchasePrice, salePrice: model.salePrice, stock: model.stock, description: model.description));
    } catch (e) {
      return Left(HiveFailure('خطأ في إنشاء المنتج: $e'));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> update(ProductEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.products);
      final existing = box.get(entity.id);
      if (existing == null) return const Left(NotFoundFailure('المنتج غير موجود'));
      final old = ProductModel.fromMap(jsonDecode(existing) as Map<String, dynamic>);
      final model = ProductModel(id: entity.id, name: entity.name, category: entity.category, purchasePrice: entity.purchasePrice, salePrice: entity.salePrice, stock: entity.stock, description: entity.description, createdAt: old.createdAt);
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(ProductEntity(id: model.id, name: model.name, category: model.category, purchasePrice: model.purchasePrice, salePrice: model.salePrice, stock: model.stock, description: model.description));
    } catch (e) {
      return Left(HiveFailure('خطأ في تحديث المنتج: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.products);
      await box.delete(id);
      return const Right(null);
    } catch (e) {
      return Left(HiveFailure('خطأ في حذف المنتج: $e'));
    }
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> search(String query) async {
    final result = await getAll();
    return result.fold(
      (l) => Left(l),
      (r) => Right(r.where((e) => e.name.contains(query) || e.category.contains(query)).toList()),
    );
  }
}
