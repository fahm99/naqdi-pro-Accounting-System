import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/transfer_entity.dart';

abstract class TransferRepository {
  Future<Either<Failure, List<TransferEntity>>> getAll();
  Future<Either<Failure, TransferEntity>> getById(String id);
  Future<Either<Failure, TransferEntity>> create(TransferEntity entity);
  Future<Either<Failure, void>> delete(String id);
}
