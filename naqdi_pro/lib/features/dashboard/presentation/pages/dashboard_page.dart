import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/service_locator.dart';
import '../../../../core/presentation/widgets/stat_card.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../cubit/dashboard_cubit.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<DashboardCubit>()..load(),
      child: const _DashboardView(),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardCubit, DashboardState>(
      builder: (context, state) {
        if (state.isLoading) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        if (state.error != null) return EmptyState(message: state.error!, icon: Icons.error_outline);
        final data = state.data!;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('ملخص النظام', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 4),
            Text('نظرة عامة على أداء النظام', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth > 1200 ? 4 : (constraints.maxWidth > 800 ? 3 : 2);
                return GridView.count(
                  crossAxisCount: crossAxisCount, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 16, crossAxisSpacing: 16, childAspectRatio: 2.2,
                  children: [
                    StatCard(title: 'إجمالي المبيعات', value: Formatters.currency(data.totalRevenue), icon: Icons.trending_up, color: AppColors.success),
                    StatCard(title: 'عدد الفواتير', value: data.totalSales.toString(), icon: Icons.receipt_long, color: AppColors.primaryLight),
                    StatCard(title: 'صافي الربح', value: Formatters.currency(data.netProfit), icon: Icons.account_balance, color: data.netProfit >= 0 ? AppColors.success : AppColors.error),
                    StatCard(title: 'إجمالي المصروفات', value: Formatters.currency(data.totalExpenses), icon: Icons.money_off, color: AppColors.error),
                    StatCard(title: 'المنتجات', value: data.totalProducts.toString(), icon: Icons.inventory_2, color: AppColors.info),
                    StatCard(title: 'العملاء', value: data.totalCustomers.toString(), icon: Icons.people, color: AppColors.primaryLight),
                    StatCard(title: 'الرصيد النقدي', value: Formatters.currency(data.cashBalance), icon: Icons.account_balance_wallet, color: AppColors.success),
                    StatCard(title: 'السندات النشطة', value: '${data.activeBonds} (${Formatters.currency(data.totalBondsAmount)})', icon: Icons.description, color: AppColors.warning),
                  ],
                );
              },
            ),
          ]),
        );
      },
    );
  }
}
