import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';

abstract class UserRepository {
  Future<Either<Failure, List<UserEntity>>> getAll();
  Future<Either<Failure, UserEntity>> getById(String id);
  Future<Either<Failure, UserEntity>> create(UserEntity entity, String password);
  Future<Either<Failure, UserEntity>> update(UserEntity entity, String? password);
  Future<Either<Failure, void>> delete(String id);
}
