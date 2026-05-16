import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../config/service_locator.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../bloc/report_cubit.dart';

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<ReportCubit>()..load(),
      child: const _ReportsView(),
    );
  }
}

class _ReportsView extends StatelessWidget {
  const _ReportsView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportCubit, ReportState>(
      builder: (context, state) {
        if (state.isLoading) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        if (state.error != null) return Center(child: Text(state.error!, style: const TextStyle(color: AppColors.error)));
        final summary = state.summary;
        if (summary == null) return const EmptyState(message: 'لا توجد بيانات', icon: Icons.bar_chart_outlined);
        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('التقارير المالية', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 24),
            Row(children: [
              Expanded(child: _statCard(context, 'إجمالي الإيرادات', Formatters.currency(summary.totalRevenue), AppColors.success)),
              const SizedBox(width: 16),
              Expanded(child: _statCard(context, 'إجمالي المصروفات', Formatters.currency(summary.totalExpenses), AppColors.error)),
              const SizedBox(width: 16),
              Expanded(child: _statCard(context, 'صافي الربح', Formatters.currency(summary.netProfit), summary.netProfit >= 0 ? AppColors.success : AppColors.error)),
            ]),
            const SizedBox(height: 32),
            Text('رسم بياني', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Container(
              height: 300, padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: AppColors.cardBg, border: Border.all(color: AppColors.border)),
              child: _buildPieChart(summary),
            ),
            const SizedBox(height: 32),
            Text('أحدث المبيعات', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            if (state.recentSales == null || state.recentSales!.isEmpty)
              const EmptyState(message: 'لا توجد مبيعات حديثة', icon: Icons.receipt_long_outlined)
            else
              ...state.recentSales!.map((s) => Container(
                padding: const EdgeInsets.all(16), margin: const EdgeInsets.only(bottom: 8),
                decoration: BoxDecoration(color: AppColors.cardBg, border: Border.all(color: AppColors.border)),
                child: Row(children: [
                  Expanded(child: Text(s.invoiceNumber, style: const TextStyle(fontWeight: FontWeight.w600))),
                  Text(s.customerName ?? 'نقدي'), const SizedBox(width: 16),
                  Text(Formatters.currency(s.total), style: const TextStyle(color: AppColors.primaryLight)),
                ]),
              )),
          ]),
        );
      },
    );
  }

  Widget _statCard(BuildContext context, String title, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: AppColors.cardBg, border: Border.all(color: AppColors.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 8),
        Text(value, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: color)),
      ]),
    );
  }

  Widget _buildPieChart(dynamic summary) {
    final revenue = summary.totalRevenue;
    final expenses = summary.totalExpenses;
    final purchases = summary.totalPurchases;
    final total = revenue + expenses + purchases;
    if (total == 0) return const Center(child: Text('لا توجد بيانات', style: TextStyle(color: AppColors.textSecondary)));
    return PieChart(PieChartData(
      sections: [
        PieChartSectionData(value: revenue, color: AppColors.success, title: 'إيرادات\n${(revenue / total * 100).toStringAsFixed(1)}%', titleStyle: const TextStyle(fontSize: 12, color: AppColors.textPrimary)),
        PieChartSectionData(value: expenses, color: AppColors.error, title: 'مصروفات\n${(expenses / total * 100).toStringAsFixed(1)}%', titleStyle: const TextStyle(fontSize: 12, color: AppColors.textPrimary)),
        PieChartSectionData(value: purchases, color: AppColors.warning, title: 'مشتريات\n${(purchases / total * 100).toStringAsFixed(1)}%', titleStyle: const TextStyle(fontSize: 12, color: AppColors.textPrimary)),
      ],
      centerSpaceRadius: 40, sectionsSpace: 2,
    ));
  }
}
