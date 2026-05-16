import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class GetAllProductsUseCase {
  final ProductRepository repository;
  GetAllProductsUseCase(this.repository);
  Future<Either<Failure, List<ProductEntity>>> call() => repository.getAll();
}

class CreateProductUseCase {
  final ProductRepository repository;
  CreateProductUseCase(this.repository);
  Future<Either<Failure, ProductEntity>> call(ProductEntity entity) => repository.create(entity);
}

class UpdateProductUseCase {
  final ProductRepository repository;
  UpdateProductUseCase(this.repository);
  Future<Either<Failure, ProductEntity>> call(ProductEntity entity) => repository.update(entity);
}

class DeleteProductUseCase {
  final ProductRepository repository;
  DeleteProductUseCase(this.repository);
  Future<Either<Failure, void>> call(String id) => repository.delete(id);
}

class SearchProductsUseCase {
  final ProductRepository repository;
  SearchProductsUseCase(this.repository);
  Future<Either<Failure, List<ProductEntity>>> call(String query) => repository.search(query);
}
