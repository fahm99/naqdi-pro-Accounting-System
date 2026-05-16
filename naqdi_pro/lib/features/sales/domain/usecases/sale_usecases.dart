import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/sale_entity.dart';
import '../repositories/sale_repository.dart';

class GetAllSalesUseCase {
  final SaleRepository repository;
  GetAllSalesUseCase(this.repository);
  Future<Either<Failure, List<SaleEntity>>> call() => repository.getAll();
}

class CreateSaleUseCase {
  final SaleRepository repository;
  CreateSaleUseCase(this.repository);
  Future<Either<Failure, SaleEntity>> call(SaleEntity entity) => repository.create(entity);
}
