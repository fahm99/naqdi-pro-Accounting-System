import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/damaged_entity.dart';

abstract class DamagedRepository {
  Future<Either<Failure, List<DamagedEntity>>> getAll();
  Future<Either<Failure, DamagedEntity>> getById(String id);
  Future<Either<Failure, DamagedEntity>> create(DamagedEntity entity);
  Future<Either<Failure, void>> delete(String id);
}
