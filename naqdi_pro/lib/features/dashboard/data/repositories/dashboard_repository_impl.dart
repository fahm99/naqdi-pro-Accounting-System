import 'package:fpdart/fpdart.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';
import '../../../../core/constants/hive_type_ids.dart';
import '../../../../core/data/models/sale_model.dart';
import '../../../../core/data/models/purchase_model.dart';

import '../../../../core/data/models/expense_model.dart';
import '../../../../core/data/models/bond_model.dart';
import '../../../../core/data/models/account_model.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/dashboard_data.dart';
import '../../domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  @override
  Future<Either<Failure, DashboardData>> getDashboardData() async {
    try {
      final salesBox = await Hive.openBox<String>(HiveBoxNames.sales);
      final purchasesBox = await Hive.openBox<String>(HiveBoxNames.purchases);
      final productsBox = await Hive.openBox<String>(HiveBoxNames.products);
      final customersBox = await Hive.openBox<String>(HiveBoxNames.customers);
      final expensesBox = await Hive.openBox<String>(HiveBoxNames.expenses);
      final bondsBox = await Hive.openBox<String>(HiveBoxNames.bonds);
      final accountsBox = await Hive.openBox<String>(HiveBoxNames.accounts);
      final usersBox = await Hive.openBox<String>(HiveBoxNames.users);

      final sales = salesBox.values.map((v) => SaleModel.fromMap(jsonDecode(v) as Map<String, dynamic>)).toList();
      final purchases = purchasesBox.values.map((v) => PurchaseModel.fromMap(jsonDecode(v) as Map<String, dynamic>)).toList();
      final expenses = expensesBox.values.map((v) => ExpenseModel.fromMap(jsonDecode(v) as Map<String, dynamic>)).toList();
      final bonds = bondsBox.values.map((v) => BondModel.fromMap(jsonDecode(v) as Map<String, dynamic>)).toList();

      final totalRevenue = sales.fold(0.0, (sum, s) => sum + s.total);
      final totalExpenses = expenses.fold(0.0, (sum, e) => sum + e.amount);
      final purchaseTotal = purchases.fold(0.0, (sum, p) => sum + p.total);
      final cashBalance = accountsBox.values.map((v) => AccountModel.fromMap(jsonDecode(v) as Map<String, dynamic>))
          .fold(0.0, (sum, a) => sum + a.balance);
      final activeBonds = bonds.where((b) => b.status == 'active' || b.status == 'partial').length;
      final totalBondsAmount = bonds.where((b) => b.status == 'active' || b.status == 'partial')
          .fold(0.0, (sum, b) => sum + b.remaining);

      return Right(DashboardData(
        totalSales: sales.length,
        totalPurchases: purchases.length,
        totalRevenue: totalRevenue,
        totalExpenses: totalExpenses,
        netProfit: totalRevenue - purchaseTotal - totalExpenses,
        totalProducts: productsBox.length,
        totalCustomers: customersBox.length,
        totalUsers: usersBox.length,
        cashBalance: cashBalance,
        activeBonds: activeBonds,
        totalBondsAmount: totalBondsAmount,
      ));
    } catch (e) {
      return const Right(DashboardData());
    }
  }
}
