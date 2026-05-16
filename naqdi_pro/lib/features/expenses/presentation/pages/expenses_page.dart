import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/service_locator.dart';
import '../../../../core/presentation/widgets/search_field.dart';
import '../../../../core/presentation/widgets/primary_button.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/presentation/widgets/confirm_dialog.dart';
import '../../../../core/presentation/widgets/toast_widget.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/entities/expense_entity.dart';
import '../bloc/expense_bloc.dart';

class ExpensesPage extends StatelessWidget {
  const ExpensesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<ExpenseBloc>()..add(LoadExpensesEvent()),
      child: const _ExpensesView(),
    );
  }
}

class _ExpensesView extends StatefulWidget {
  const _ExpensesView();
  @override
  State<_ExpensesView> createState() => _ExpensesViewState();
}

class _ExpensesViewState extends State<_ExpensesView> {
  final _searchController = TextEditingController();

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  Future<void> _showDialog({ExpenseEntity? item}) async {
    final numCtrl = TextEditingController(text: item?.expenseNumber ?? '');
    final catCtrl = TextEditingController(text: item?.category ?? '');
    final amtCtrl = TextEditingController(text: item?.amount.toString() ?? '');
    final descCtrl = TextEditingController(text: item?.description ?? '');
    final formKey = GlobalKey<FormState>();
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(textDirection: TextDirection.rtl, child: Dialog(
        child: Padding(padding: const EdgeInsets.all(24), child: Form(key: formKey, child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(item == null ? 'إضافة مصروف' : 'تعديل مصروف', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 20),
          TextFormField(controller: numCtrl, decoration: const InputDecoration(labelText: 'رقم المصروف'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12), TextFormField(controller: catCtrl, decoration: const InputDecoration(labelText: 'التصنيف'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12), TextFormField(controller: amtCtrl, decoration: const InputDecoration(labelText: 'المبلغ'), keyboardType: TextInputType.number, validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12), TextFormField(controller: descCtrl, decoration: const InputDecoration(labelText: 'الوصف'), maxLines: 2),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
            const SizedBox(width: 12), ElevatedButton(onPressed: () { if (formKey.currentState!.validate()) Navigator.pop(ctx, true); }, child: const Text('حفظ')),
          ]),
        ]))),
      )));
    if (result == true) {
      final entity = ExpenseEntity(id: item?.id ?? '', expenseNumber: numCtrl.text.trim(), category: catCtrl.text.trim(), amount: double.tryParse(amtCtrl.text) ?? 0, description: descCtrl.text.trim());
      if (item == null) { context.read<ExpenseBloc>().add(CreateExpenseEvent(entity)); } else { context.read<ExpenseBloc>().add(UpdateExpenseEvent(entity)); }
      ToastWidget.show(context, item == null ? 'تمت إضافة المصروف' : 'تم تحديث المصروف', type: ToastType.success);
    }
  }

  Future<void> _delete(ExpenseEntity item) async {
    if (await ConfirmDialog.show(context, title: 'حذف مصروف', message: 'هل أنت متأكد؟') == true) {
      context.read<ExpenseBloc>().add(DeleteExpenseEvent(item.id));
      ToastWidget.show(context, 'تم الحذف', type: ToastType.success);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ExpenseBloc, ExpenseState>(
      builder: (context, state) {
        if (state is ExpenseLoading || state is ExpenseInitial) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        if (state is ExpenseError) return Center(child: Text(state.message, style: const TextStyle(color: AppColors.error)));
        final items = (state as ExpenseLoaded).expenses;
        final q = _searchController.text.trim().toLowerCase();
        final filtered = q.isEmpty ? items : items.where((e) => e.expenseNumber.contains(q) || e.category.contains(q)).toList();
        return Column(children: [
          Padding(padding: const EdgeInsets.all(24), child: Row(children: [
            Expanded(child: SearchField(controller: _searchController, onChanged: (_) => setState(() {}))),
            const SizedBox(width: 16), PrimaryButton(label: 'إضافة مصروف', icon: Icons.add, onPressed: () => _showDialog()),
          ])),
          if (filtered.isEmpty) const Expanded(child: EmptyState(message: 'لا توجد مصروفات', icon: Icons.money_off_outlined))
          else Expanded(child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 24), child: DataTable(
            headingRowColor: WidgetStateProperty.all(AppColors.surfaceLight),
            dataRowColor: WidgetStateProperty.all(AppColors.cardBg),
            border: TableBorder.all(color: AppColors.border), columnSpacing: 24, horizontalMargin: 16,
            headingTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.primaryLight),
            dataTextStyle: Theme.of(context).textTheme.bodyMedium,
            columns: const [DataColumn(label: Text('الرقم')), DataColumn(label: Text('التصنيف')), DataColumn(label: Text('المبلغ')), DataColumn(label: Text(''))],
            rows: filtered.map((e) => DataRow(cells: [
              DataCell(Text(e.expenseNumber)), DataCell(Text(e.category)),
              DataCell(Text(Formatters.currency(e.amount), style: const TextStyle(color: AppColors.error, fontWeight: FontWeight.w600))),
              DataCell(Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(icon: const Icon(Icons.edit, size: 18, color: AppColors.primaryLight), onPressed: () => _showDialog(item: e)),
                IconButton(icon: const Icon(Icons.delete, size: 18, color: AppColors.error), onPressed: () => _delete(e)),
              ])),
            ])).toList(),
          ))),
        ]);
      },
    );
  }
}
