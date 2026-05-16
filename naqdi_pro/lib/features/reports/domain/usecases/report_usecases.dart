import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../repositories/report_repository.dart';
import '../../../sales/domain/entities/sale_entity.dart';
import '../../../expenses/domain/entities/expense_entity.dart';

class GetReportSummaryUseCase {
  final ReportRepository repository;
  GetReportSummaryUseCase(this.repository);
  Future<Either<Failure, ReportSummary>> call() => repository.getSummary();
}

class GetRecentSalesUseCase {
  final ReportRepository repository;
  GetRecentSalesUseCase(this.repository);
  Future<Either<Failure, List<SaleEntity>>> call(int limit) => repository.getRecentSales(limit);
}

class GetRecentExpensesUseCase {
  final ReportRepository repository;
  GetRecentExpensesUseCase(this.repository);
  Future<Either<Failure, List<ExpenseEntity>>> call(int limit) => repository.getRecentExpenses(limit);
}
