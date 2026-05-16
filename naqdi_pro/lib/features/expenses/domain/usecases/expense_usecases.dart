import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/expense_entity.dart';
import '../repositories/expense_repository.dart';

class GetAllExpensesUseCase {
  final ExpenseRepository repository;
  GetAllExpensesUseCase(this.repository);
  Future<Either<Failure, List<ExpenseEntity>>> call() => repository.getAll();
}

class CreateExpenseUseCase {
  final ExpenseRepository repository;
  CreateExpenseUseCase(this.repository);
  Future<Either<Failure, ExpenseEntity>> call(ExpenseEntity entity) => repository.create(entity);
}

class UpdateExpenseUseCase {
  final ExpenseRepository repository;
  UpdateExpenseUseCase(this.repository);
  Future<Either<Failure, ExpenseEntity>> call(ExpenseEntity entity) => repository.update(entity);
}

class DeleteExpenseUseCase {
  final ExpenseRepository repository;
  DeleteExpenseUseCase(this.repository);
  Future<Either<Failure, void>> call(String id) => repository.delete(id);
}
