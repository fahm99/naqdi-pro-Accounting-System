import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/damaged_entity.dart';
import '../repositories/damaged_repository.dart';

class GetAllDamagedUseCase {
  final DamagedRepository repository;
  GetAllDamagedUseCase(this.repository);
  Future<Either<Failure, List<DamagedEntity>>> call() => repository.getAll();
}

class CreateDamagedUseCase {
  final DamagedRepository repository;
  CreateDamagedUseCase(this.repository);
  Future<Either<Failure, DamagedEntity>> call(DamagedEntity entity) => repository.create(entity);
}

class DeleteDamagedUseCase {
  final DamagedRepository repository;
  DeleteDamagedUseCase(this.repository);
  Future<Either<Failure, void>> call(String id) => repository.delete(id);
}
