import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import '../../../../../core/constants/hive_type_ids.dart';
import '../../../../../core/data/models/sale_model.dart';
import '../../../../../core/data/models/purchase_model.dart';
import '../../../../../core/data/models/expense_model.dart';
import '../../../../../core/error/failures.dart';
import '../../../sales/domain/entities/sale_entity.dart';
import '../../../expenses/domain/entities/expense_entity.dart';
import '../../domain/repositories/report_repository.dart';

class ReportRepositoryImpl implements ReportRepository {
  SaleItemEntity _saleItem(SaleItem m) => SaleItemEntity(productId: m.productId, productName: m.productName, quantity: m.quantity, unitPrice: m.unitPrice, total: m.total);

  @override
  Future<Either<Failure, ReportSummary>> getSummary() async {
    try {
      final salesBox = await Hive.openBox<String>(HiveBoxNames.sales);
      final purchasesBox = await Hive.openBox<String>(HiveBoxNames.purchases);
      final expensesBox = await Hive.openBox<String>(HiveBoxNames.expenses);

      final sales = salesBox.values.map((v) => SaleModel.fromMap(jsonDecode(v) as Map<String, dynamic>)).toList();
      final expenses = expensesBox.values.map((v) => ExpenseModel.fromMap(jsonDecode(v) as Map<String, dynamic>)).toList();
      final purchases = purchasesBox.values.map((v) => jsonDecode(v) as Map<String, dynamic>).toList();

      final totalRevenue = sales.fold(0.0, (s, e) => s + e.total);
      final totalExpenses = expenses.fold(0.0, (s, e) => s + e.amount);
      final totalPurchases = purchases.fold(0.0, (s, e) => s + ((e['total'] as num?)?.toDouble() ?? 0.0));

      return Right(ReportSummary(
        totalRevenue: totalRevenue,
        totalExpenses: totalExpenses,
        totalPurchases: totalPurchases,
        netProfit: totalRevenue - totalPurchases - totalExpenses,
        totalSalesCount: sales.length,
        totalPurchaseCount: purchases.length,
      ));
    } catch (e) {
      return const Right(ReportSummary());
    }
  }

  @override
  Future<Either<Failure, List<SaleEntity>>> getRecentSales(int limit) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.sales);
      var items = box.values.map((v) {
        final m = SaleModel.fromMap(jsonDecode(v) as Map<String, dynamic>);
        return SaleEntity(id: m.id, invoiceNumber: m.invoiceNumber, customerId: m.customerId, customerName: m.customerName, items: m.items.map(_saleItem).toList(), subtotal: m.subtotal, discount: m.discount, total: m.total, paid: m.paid, remaining: m.remaining, paymentMethod: m.paymentMethod, status: m.status, notes: m.notes, createdBy: m.createdBy, createdAt: m.createdAt);
      }).toList();
      items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return Right(items.take(limit).toList());
    } catch (e) {
      return Left(HiveFailure('خطأ: $e'));
    }
  }

  @override
  Future<Either<Failure, List<ExpenseEntity>>> getRecentExpenses(int limit) async {
    try {
      final box = await Hive.openBox<String>(HiveBoxNames.expenses);
      var items = box.values.map((v) {
        final m = ExpenseModel.fromMap(jsonDecode(v) as Map<String, dynamic>);
        return ExpenseEntity(id: m.id, expenseNumber: m.expenseNumber, category: m.category, amount: m.amount, description: m.description);
      }).toList();
      items.sort((a, b) => b.expenseNumber.compareTo(a.expenseNumber));
      return Right(items.take(limit).toList());
    } catch (e) {
      return Left(HiveFailure('خطأ: $e'));
    }
  }
}
