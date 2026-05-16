import 'package:fpdart/fpdart.dart';
import '../../../../core/error/failures.dart';
import '../../../sales/domain/entities/sale_entity.dart';
import '../../../expenses/domain/entities/expense_entity.dart';

class ReportSummary {
  final double totalRevenue;
  final double totalExpenses;
  final double totalPurchases;
  final double netProfit;
  final int totalSalesCount;
  final int totalPurchaseCount;

  const ReportSummary({
    this.totalRevenue = 0,
    this.totalExpenses = 0,
    this.totalPurchases = 0,
    this.netProfit = 0,
    this.totalSalesCount = 0,
    this.totalPurchaseCount = 0,
  });
}

abstract class ReportRepository {
  Future<Either<Failure, ReportSummary>> getSummary();
  Future<Either<Failure, List<SaleEntity>>> getRecentSales(int limit);
  Future<Either<Failure, List<ExpenseEntity>>> getRecentExpenses(int limit);
}
