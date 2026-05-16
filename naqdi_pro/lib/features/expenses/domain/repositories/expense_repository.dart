import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../entities/expense_entity.dart';

abstract class ExpenseRepository {
  Future<Either<Failure, List<ExpenseEntity>>> getAll();
  Future<Either<Failure, ExpenseEntity>> getById(String id);
  Future<Either<Failure, ExpenseEntity>> create(ExpenseEntity entity);
  Future<Either<Failure, ExpenseEntity>> update(ExpenseEntity entity);
  Future<Either<Failure, void>> delete(String id);
}
