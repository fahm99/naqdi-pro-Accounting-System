import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/purchase_entity.dart';

abstract class PurchaseRepository {
  Future<Either<Failure, List<PurchaseEntity>>> getAll();
  Future<Either<Failure, PurchaseEntity>> getById(String id);
  Future<Either<Failure, PurchaseEntity>> create(PurchaseEntity entity);
  Future<Either<Failure, void>> delete(String id);
}
