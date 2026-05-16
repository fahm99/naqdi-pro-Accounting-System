import 'package:equatable/equatable.dart';

class DashboardData extends Equatable {
  final int totalSales;
  final int totalPurchases;
  final double totalRevenue;
  final double totalExpenses;
  final double netProfit;
  final int totalProducts;
  final int totalCustomers;
  final int totalUsers;
  final double cashBalance;
  final int activeBonds;
  final double totalBondsAmount;

  const DashboardData({
    this.totalSales = 0,
    this.totalPurchases = 0,
    this.totalRevenue = 0,
    this.totalExpenses = 0,
    this.netProfit = 0,
    this.totalProducts = 0,
    this.totalCustomers = 0,
    this.totalUsers = 0,
    this.cashBalance = 0,
    this.activeBonds = 0,
    this.totalBondsAmount = 0,
  });

  @override
  List<Object?> get props => [
    totalSales, totalPurchases, totalRevenue, totalExpenses, netProfit,
    totalProducts, totalCustomers, totalUsers, cashBalance, activeBonds,
    totalBondsAmount,
  ];
}
