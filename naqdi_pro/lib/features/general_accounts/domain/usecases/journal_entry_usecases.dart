import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/journal_entry_entity.dart';
import '../repositories/journal_entry_repository.dart';

class GetAllJournalEntriesUseCase {
  final JournalEntryRepository repository;
  GetAllJournalEntriesUseCase(this.repository);
  Future<Either<Failure, List<JournalEntryEntity>>> call() => repository.getAll();
}

class CreateJournalEntryUseCase {
  final JournalEntryRepository repository;
  CreateJournalEntryUseCase(this.repository);
  Future<Either<Failure, JournalEntryEntity>> call(JournalEntryEntity entity) => repository.create(entity);
}
