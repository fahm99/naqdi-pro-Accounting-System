import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';

class GetAllUsersUseCase {
  final UserRepository repository;
  GetAllUsersUseCase(this.repository);
  Future<Either<Failure, List<UserEntity>>> call() => repository.getAll();
}

class CreateUserUseCase {
  final UserRepository repository;
  CreateUserUseCase(this.repository);
  Future<Either<Failure, UserEntity>> call(UserEntity entity, String password) => repository.create(entity, password);
}

class UpdateUserUseCase {
  final UserRepository repository;
  UpdateUserUseCase(this.repository);
  Future<Either<Failure, UserEntity>> call(UserEntity entity, String? password) => repository.update(entity, password);
}

class DeleteUserUseCase {
  final UserRepository repository;
  DeleteUserUseCase(this.repository);
  Future<Either<Failure, void>> call(String id) => repository.delete(id);
}
