import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/transfer_entity.dart';
import '../repositories/transfer_repository.dart';

class GetAllTransfersUseCase {
  final TransferRepository repository;
  GetAllTransfersUseCase(this.repository);
  Future<Either<Failure, List<TransferEntity>>> call() => repository.getAll();
}

class CreateTransferUseCase {
  final TransferRepository repository;
  CreateTransferUseCase(this.repository);
  Future<Either<Failure, TransferEntity>> call(TransferEntity entity) => repository.create(entity);
}

class DeleteTransferUseCase {
  final TransferRepository repository;
  DeleteTransferUseCase(this.repository);
  Future<Either<Failure, void>> call(String id) => repository.delete(id);
}
