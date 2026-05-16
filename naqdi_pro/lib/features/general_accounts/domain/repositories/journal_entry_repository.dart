import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/journal_entry_entity.dart';

abstract class JournalEntryRepository {
  Future<Either<Failure, List<JournalEntryEntity>>> getAll();
  Future<Either<Failure, JournalEntryEntity>> getById(String id);
  Future<Either<Failure, JournalEntryEntity>> create(JournalEntryEntity entity);
  Future<Either<Failure, void>> delete(String id);
}
