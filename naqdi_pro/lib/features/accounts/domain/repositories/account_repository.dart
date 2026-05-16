import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/account_entity.dart';

abstract class AccountRepository {
  Future<Either<Failure, List<AccountEntity>>> getAll();
  Future<Either<Failure, AccountEntity>> getById(String id);
  Future<Either<Failure, AccountEntity>> create(AccountEntity entity);
  Future<Either<Failure, AccountEntity>> update(AccountEntity entity);
  Future<Either<Failure, void>> delete(String id);
}
