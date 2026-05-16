import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/service_locator.dart';
import '../../../../core/presentation/widgets/search_field.dart';
import '../../../../core/presentation/widgets/primary_button.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/entities/sale_entity.dart';
import '../bloc/sale_bloc.dart';

class SalesPage extends StatelessWidget {
  const SalesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<SaleBloc>()..add(LoadSalesEvent()),
      child: const _SalesView(),
    );
  }
}

class _SalesView extends StatefulWidget {
  const _SalesView();
  @override
  State<_SalesView> createState() => _SalesViewState();
}

class _SalesViewState extends State<_SalesView> {
  final _searchController = TextEditingController();
  final List<SaleEntity> _allSales = [];

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  void _showInvoice(SaleEntity sale) {
    showDialog(
      context: context,
      builder: (ctx) => Directionality(textDirection: TextDirection.rtl, child: Dialog(
        child: Container(width: 600, padding: const EdgeInsets.all(24), child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('فاتورة ${sale.invoiceNumber}', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 20),
          Row(children: [
            Text('التاريخ: ${Formatters.date(sale.createdAt)}', style: Theme.of(context).textTheme.bodyMedium),
            if (sale.customerName != null) ...[const SizedBox(width: 24), Text('العميل: ${sale.customerName}', style: Theme.of(context).textTheme.bodyMedium)],
          ]),
          const SizedBox(height: 16), const Divider(), const SizedBox(height: 8),
          ...sale.items.map((i) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Row(children: [
            Expanded(child: Text(i.productName)), Text('${i.quantity} × ${i.unitPrice.toStringAsFixed(2)}'), const SizedBox(width: 16),
            Text('${i.total.toStringAsFixed(2)} ر.س', style: const TextStyle(fontWeight: FontWeight.w600)),
          ]))),
          const SizedBox(height: 8), const Divider(), const SizedBox(height: 8),
          Text('الإجمالي: ${Formatters.currency(sale.total)}', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.primaryLight)),
          const SizedBox(height: 24), Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إغلاق')),
          ]),
        ]))),
      )),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SaleBloc, SaleState>(
      builder: (context, state) {
        if (state is SaleLoading || state is SaleInitial) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        if (state is SaleError) return Center(child: Text(state.message, style: const TextStyle(color: AppColors.error)));
        final items = (state as SaleLoaded).sales;
        final query = _searchController.text.trim().toLowerCase();
        final filtered = query.isEmpty ? items : items.where((e) => e.invoiceNumber.toLowerCase().contains(query) || (e.customerName?.toLowerCase().contains(query) ?? false)).toList();
        return Column(children: [
          Padding(padding: const EdgeInsets.all(24), child: Row(children: [
            Expanded(child: SearchField(controller: _searchController, onChanged: (_) => setState(() {}))),
            const SizedBox(width: 16), PrimaryButton(label: 'فاتورة جديدة', icon: Icons.add, onPressed: () {}),
          ])),
          if (filtered.isEmpty) const Expanded(child: EmptyState(message: 'لا توجد فواتير مبيعات', icon: Icons.receipt_long_outlined))
          else Expanded(child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 24), child: DataTable(
            headingRowColor: WidgetStateProperty.all(AppColors.surfaceLight),
            dataRowColor: WidgetStateProperty.all(AppColors.cardBg),
            border: TableBorder.all(color: AppColors.border), columnSpacing: 24, horizontalMargin: 16,
            headingTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.primaryLight),
            dataTextStyle: Theme.of(context).textTheme.bodyMedium,
            columns: const [DataColumn(label: Text('الفاتورة')), DataColumn(label: Text('العميل')), DataColumn(label: Text('التاريخ')), DataColumn(label: Text('الإجمالي')), DataColumn(label: Text('')), DataColumn(label: Text(''))],
            rows: filtered.map((e) => DataRow(onSelectChanged: (_) => _showInvoice(e), cells: [
              DataCell(Text(e.invoiceNumber, style: const TextStyle(fontWeight: FontWeight.w600))),
              DataCell(Text(e.customerName ?? 'نقدي')),
              DataCell(Text(Formatters.date(e.createdAt))),
              DataCell(Text(Formatters.currency(e.total), style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.primaryLight))),
              DataCell(Text(e.status == 'completed' ? 'مكتمل' : e.status, style: TextStyle(color: e.status == 'completed' ? AppColors.success : AppColors.warning))),
              DataCell(IconButton(icon: const Icon(Icons.visibility, size: 18, color: AppColors.primaryLight), onPressed: () => _showInvoice(e))),
            ])).toList(),
          ))),
        ]);
      },
    );
  }
}
