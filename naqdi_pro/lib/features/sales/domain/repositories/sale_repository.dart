import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/sale_entity.dart';

abstract class SaleRepository {
  Future<Either<Failure, List<SaleEntity>>> getAll();
  Future<Either<Failure, SaleEntity>> getById(String id);
  Future<Either<Failure, SaleEntity>> create(SaleEntity entity);
  Future<Either<Failure, void>> delete(String id);
}
