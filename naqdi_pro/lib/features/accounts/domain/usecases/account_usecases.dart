import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/account_entity.dart';
import '../repositories/account_repository.dart';

class GetAllAccountsUseCase {
  final AccountRepository repository;
  GetAllAccountsUseCase(this.repository);
  Future<Either<Failure, List<AccountEntity>>> call() => repository.getAll();
}

class CreateAccountUseCase {
  final AccountRepository repository;
  CreateAccountUseCase(this.repository);
  Future<Either<Failure, AccountEntity>> call(AccountEntity entity) => repository.create(entity);
}

class UpdateAccountUseCase {
  final AccountRepository repository;
  UpdateAccountUseCase(this.repository);
  Future<Either<Failure, AccountEntity>> call(AccountEntity entity) => repository.update(entity);
}

class DeleteAccountUseCase {
  final AccountRepository repository;
  DeleteAccountUseCase(this.repository);
  Future<Either<Failure, void>> call(String id) => repository.delete(id);
}
