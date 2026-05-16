import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/purchase_entity.dart';
import '../repositories/purchase_repository.dart';

class GetAllPurchasesUseCase {
  final PurchaseRepository repository;
  GetAllPurchasesUseCase(this.repository);
  Future<Either<Failure, List<PurchaseEntity>>> call() => repository.getAll();
}

class CreatePurchaseUseCase {
  final PurchaseRepository repository;
  CreatePurchaseUseCase(this.repository);
  Future<Either<Failure, PurchaseEntity>> call(PurchaseEntity entity) => repository.create(entity);
}
