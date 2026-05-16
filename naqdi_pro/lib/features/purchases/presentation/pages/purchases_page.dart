import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/service_locator.dart';
import '../../../../core/presentation/widgets/search_field.dart';
import '../../../../core/presentation/widgets/primary_button.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../bloc/purchase_bloc.dart';

class PurchasesPage extends StatelessWidget {
  const PurchasesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<PurchaseBloc>()..add(LoadPurchasesEvent()),
      child: const _PurchasesView(),
    );
  }
}

class _PurchasesView extends StatefulWidget {
  const _PurchasesView();
  @override
  State<_PurchasesView> createState() => _PurchasesViewState();
}

class _PurchasesViewState extends State<_PurchasesView> {
  final _searchController = TextEditingController();

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PurchaseBloc, PurchaseState>(
      builder: (context, state) {
        if (state is PurchaseLoading || state is PurchaseInitial) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        if (state is PurchaseError) return Center(child: Text(state.message, style: const TextStyle(color: AppColors.error)));
        final items = (state as PurchaseLoaded).purchases;
        final query = _searchController.text.trim().toLowerCase();
        final filtered = query.isEmpty ? items : items.where((e) => e.invoiceNumber.toLowerCase().contains(query) || (e.supplierName?.toLowerCase().contains(query) ?? false)).toList();
        return Column(children: [
          Padding(padding: const EdgeInsets.all(24), child: Row(children: [
            Expanded(child: SearchField(controller: _searchController, onChanged: (_) => setState(() {}))),
            const SizedBox(width: 16), PrimaryButton(label: 'فاتورة مشتريات جديدة', icon: Icons.add, onPressed: () {}),
          ])),
          if (filtered.isEmpty) const Expanded(child: EmptyState(message: 'لا توجد فواتير مشتريات', icon: Icons.shopping_cart_outlined))
          else Expanded(child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 24), child: DataTable(
            headingRowColor: WidgetStateProperty.all(AppColors.surfaceLight),
            dataRowColor: WidgetStateProperty.all(AppColors.cardBg),
            border: TableBorder.all(color: AppColors.border), columnSpacing: 24, horizontalMargin: 16,
            headingTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.primaryLight),
            dataTextStyle: Theme.of(context).textTheme.bodyMedium,
            columns: const [DataColumn(label: Text('الفاتورة')), DataColumn(label: Text('المورد')), DataColumn(label: Text('التاريخ')), DataColumn(label: Text('الإجمالي')), DataColumn(label: Text('الحالة'))],
            rows: filtered.map((e) => DataRow(cells: [
              DataCell(Text(e.invoiceNumber, style: const TextStyle(fontWeight: FontWeight.w600))),
              DataCell(Text(e.supplierName ?? '-')),
              DataCell(Text(Formatters.date(e.createdAt))),
              DataCell(Text(Formatters.currency(e.total), style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.primaryLight))),
              DataCell(Text(e.status == 'completed' ? 'مكتمل' : e.status, style: TextStyle(color: e.status == 'completed' ? AppColors.success : AppColors.warning))),
            ])).toList(),
          ))),
        ]);
      },
    );
  }
}
