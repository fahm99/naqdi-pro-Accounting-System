import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/bond_entity.dart';

abstract class BondRepository {
  Future<Either<Failure, List<BondEntity>>> getAll();
  Future<Either<Failure, BondEntity>> getById(String id);
  Future<Either<Failure, BondEntity>> create(BondEntity entity);
  Future<Either<Failure, BondEntity>> update(BondEntity entity);
  Future<Either<Failure, void>> delete(String id);
}
