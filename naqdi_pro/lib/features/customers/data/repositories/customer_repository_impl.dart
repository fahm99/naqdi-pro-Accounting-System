import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../../../../../core/constants/hive_type_ids.dart';
import '../../../../../core/data/models/customer_model.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/entities/customer_entity.dart';
import '../../domain/repositories/customer_repository.dart';

class CustomerRepositoryImpl implements CustomerRepository {
  @override
  Future<Either<Failure, List<CustomerEntity>>> getAll() async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.customers);
      final items = box.values.map((v) {
        final m = CustomerModel.fromMap(jsonDecode(v) as Map<String, dynamic>);
        return CustomerEntity(id: m.id, name: m.name, phone: m.phone, address: m.address, balance: m.balance);
      }).toList();
      return Right(items);
    } catch (e) {
      return Left(HiveFailure('خطأ في تحميل العملاء: $e'));
    }
  }

  @override
  Future<Either<Failure, CustomerEntity>> getById(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.customers);
      final data = box.get(id);
      if (data == null) return const Left(NotFoundFailure('العميل غير موجود'));
      final m = CustomerModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
      return Right(CustomerEntity(id: m.id, name: m.name, phone: m.phone, address: m.address, balance: m.balance));
    } catch (e) {
      return Left(HiveFailure('خطأ: $e'));
    }
  }

  @override
  Future<Either<Failure, CustomerEntity>> create(CustomerEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.customers);
      final model = CustomerModel(id: const Uuid().v4(), name: entity.name, phone: entity.phone, address: entity.address, balance: entity.balance, createdAt: DateTime.now());
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(CustomerEntity(id: model.id, name: model.name, phone: model.phone, address: model.address, balance: model.balance));
    } catch (e) {
      return Left(HiveFailure('خطأ في إنشاء العميل: $e'));
    }
  }

  @override
  Future<Either<Failure, CustomerEntity>> update(CustomerEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.customers);
      final existing = box.get(entity.id);
      if (existing == null) return const Left(NotFoundFailure('العميل غير موجود'));
      final old = CustomerModel.fromMap(jsonDecode(existing) as Map<String, dynamic>);
      final model = CustomerModel(id: entity.id, name: entity.name, phone: entity.phone, address: entity.address, balance: entity.balance, createdAt: old.createdAt);
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(CustomerEntity(id: model.id, name: model.name, phone: model.phone, address: model.address, balance: model.balance));
    } catch (e) {
      return Left(HiveFailure('خطأ في تحديث العميل: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.customers);
      await box.delete(id);
      return const Right(null);
    } catch (e) {
      return Left(HiveFailure('خطأ في حذف العميل: $e'));
    }
  }

  @override
  Future<Either<Failure, List<CustomerEntity>>> search(String query) async {
    final result = await getAll();
    return result.fold(
      (l) => Left(l),
      (r) => Right(r.where((e) => e.name.contains(query) || (e.phone?.contains(query) ?? false)).toList()),
    );
  }
}
