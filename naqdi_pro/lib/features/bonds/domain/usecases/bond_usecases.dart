import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/bond_entity.dart';
import '../repositories/bond_repository.dart';

class GetAllBondsUseCase {
  final BondRepository repository;
  GetAllBondsUseCase(this.repository);
  Future<Either<Failure, List<BondEntity>>> call() => repository.getAll();
}

class CreateBondUseCase {
  final BondRepository repository;
  CreateBondUseCase(this.repository);
  Future<Either<Failure, BondEntity>> call(BondEntity entity) => repository.create(entity);
}

class UpdateBondUseCase {
  final BondRepository repository;
  UpdateBondUseCase(this.repository);
  Future<Either<Failure, BondEntity>> call(BondEntity entity) => repository.update(entity);
}

class DeleteBondUseCase {
  final BondRepository repository;
  DeleteBondUseCase(this.repository);
  Future<Either<Failure, void>> call(String id) => repository.delete(id);
}
