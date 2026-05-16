import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/customer_entity.dart';
import '../repositories/customer_repository.dart';

class GetAllCustomersUseCase {
  final CustomerRepository repository;
  GetAllCustomersUseCase(this.repository);
  Future<Either<Failure, List<CustomerEntity>>> call() => repository.getAll();
}

class CreateCustomerUseCase {
  final CustomerRepository repository;
  CreateCustomerUseCase(this.repository);
  Future<Either<Failure, CustomerEntity>> call(CustomerEntity entity) => repository.create(entity);
}

class UpdateCustomerUseCase {
  final CustomerRepository repository;
  UpdateCustomerUseCase(this.repository);
  Future<Either<Failure, CustomerEntity>> call(CustomerEntity entity) => repository.update(entity);
}

class DeleteCustomerUseCase {
  final CustomerRepository repository;
  DeleteCustomerUseCase(this.repository);
  Future<Either<Failure, void>> call(String id) => repository.delete(id);
}

class SearchCustomersUseCase {
  final CustomerRepository repository;
  SearchCustomersUseCase(this.repository);
  Future<Either<Failure, List<CustomerEntity>>> call(String query) => repository.search(query);
}
