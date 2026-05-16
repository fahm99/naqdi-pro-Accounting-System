import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import 'package:uuid/uuid.dart';
import '../../../../../core/constants/hive_type_ids.dart';
import '../../../../../core/data/models/journal_entry_model.dart';
import '../../../../../core/error/failures.dart';
import '../../domain/entities/journal_entry_entity.dart';
import '../../domain/repositories/journal_entry_repository.dart';

class JournalEntryRepositoryImpl implements JournalEntryRepository {
  @override
  Future<Either<Failure, List<JournalEntryEntity>>> getAll() async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.journal);
      final items = box.values.map((v) {
        final m = JournalEntryModel.fromMap(jsonDecode(v) as Map<String, dynamic>);
        return JournalEntryEntity(id: m.id, entryNumber: m.entryNumber, description: m.description, type: m.type, debit: m.debit, credit: m.credit, accountId: m.accountId, referenceType: m.referenceType, referenceId: m.referenceId);
      }).toList();
      items.sort((a, b) => b.entryNumber.compareTo(a.entryNumber));
      return Right(items);
    } catch (e) {
      return Left(HiveFailure('خطأ في تحميل القيود: $e'));
    }
  }

  @override
  Future<Either<Failure, JournalEntryEntity>> getById(String id) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.journal);
      final data = box.get(id);
      if (data == null) return const Left(NotFoundFailure('القيد غير موجود'));
      final m = JournalEntryModel.fromMap(jsonDecode(data) as Map<String, dynamic>);
      return Right(JournalEntryEntity(id: m.id, entryNumber: m.entryNumber, description: m.description, type: m.type, debit: m.debit, credit: m.credit, accountId: m.accountId, referenceType: m.referenceType, referenceId: m.referenceId));
    } catch (e) {
      return Left(HiveFailure('خطأ: $e'));
    }
  }

  @override
  Future<Either<Failure, JournalEntryEntity>> create(JournalEntryEntity entity) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.journal);
      final model = JournalEntryModel(id: const Uuid().v4(), entryNumber: entity.entryNumber, description: entity.description, type: entity.type, debit: entity.debit, credit: entity.credit, accountId: entity.accountId, referenceType: entity.referenceType, referenceId: entity.referenceId, createdBy: '', createdAt: DateTime.now());
      await box.put(model.id, jsonEncode(model.toMap()));
      return Right(JournalEntryEntity(id: model.id, entryNumber: model.entryNumber, description: model.description, type: model.type, debit: model.debit, credit: model.credit, accountId: model.accountId, referenceType: model.referenceType, referenceId: model.referenceId));
    } catch (e) {
      return Left(HiveFailure('خطأ في إنشاء القيد: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    try { final box = await Hive.openBox<String>(HiveBoxNames.journal); await box.delete(id); return const Right(null); }
    catch (e) { return Left(HiveFailure('خطأ: $e')); }
  }
}
