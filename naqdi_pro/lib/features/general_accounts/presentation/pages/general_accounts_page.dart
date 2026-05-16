import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/service_locator.dart';
import '../../../../core/presentation/widgets/primary_button.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/presentation/widgets/toast_widget.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/formatters.dart';
import '../../domain/entities/journal_entry_entity.dart';
import '../bloc/journal_entry_bloc.dart';

class GeneralAccountsPage extends StatelessWidget {
  const GeneralAccountsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<JournalEntryBloc>()..add(LoadJournalEntriesEvent()),
      child: const _GeneralAccountsView(),
    );
  }
}

class _GeneralAccountsView extends StatelessWidget {
  const _GeneralAccountsView();

  String _typeText(String t) => switch (t) { 'income' => 'إيراد', 'expense' => 'مصروف', 'transfer' => 'تحويل', 'adjustment' => 'تسوية', _ => t };

  Future<void> _showAddDialog(BuildContext context) async {
    final numCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final debitCtrl = TextEditingController();
    final creditCtrl = TextEditingController();
    final accCtrl = TextEditingController();
    String type = 'adjustment';
    final formKey = GlobalKey<FormState>();
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(textDirection: TextDirection.rtl, child: Dialog(
        child: Padding(padding: const EdgeInsets.all(24), child: Form(key: formKey, child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('إضافة قيد يومية', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 20),
          TextFormField(controller: numCtrl, decoration: const InputDecoration(labelText: 'رقم القيد'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(value: type, decoration: const InputDecoration(labelText: 'النوع'), items: const [
            DropdownMenuItem(value: 'income', child: Text('إيراد')), DropdownMenuItem(value: 'expense', child: Text('مصروف')), DropdownMenuItem(value: 'transfer', child: Text('تحويل')), DropdownMenuItem(value: 'adjustment', child: Text('تسوية')),
          ], onChanged: (v) { if (v != null) type = v; }),
          const SizedBox(height: 12), TextFormField(controller: descCtrl, decoration: const InputDecoration(labelText: 'البيان'), maxLines: 2, validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: TextFormField(controller: debitCtrl, decoration: const InputDecoration(labelText: 'مدين'), keyboardType: TextInputType.number, validator: (v) => v?.isEmpty == true ? 'مطلوب' : null)),
            const SizedBox(width: 12),
            Expanded(child: TextFormField(controller: creditCtrl, decoration: const InputDecoration(labelText: 'دائن'), keyboardType: TextInputType.number, validator: (v) => v?.isEmpty == true ? 'مطلوب' : null)),
          ]),
          const SizedBox(height: 12), TextFormField(controller: accCtrl, decoration: const InputDecoration(labelText: 'رقم الحساب')),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
            const SizedBox(width: 12), ElevatedButton(onPressed: () { if (formKey.currentState!.validate()) Navigator.pop(ctx, true); }, child: const Text('حفظ')),
          ]),
        ]))),
      ))),
    );
    if (result == true) {
      final entity = JournalEntryEntity(id: '', entryNumber: numCtrl.text.trim(), description: descCtrl.text.trim(), type: type, debit: double.tryParse(debitCtrl.text) ?? 0, credit: double.tryParse(creditCtrl.text) ?? 0, accountId: accCtrl.text.trim());
      context.read<JournalEntryBloc>().add(CreateJournalEntryEvent(entity));
      ToastWidget.show(context, 'تمت إضافة القيد', type: ToastType.success);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<JournalEntryBloc, JournalEntryState>(
      builder: (context, state) {
        if (state is JournalEntryLoading || state is JournalEntryInitial) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        if (state is JournalEntryError) return Center(child: Text(state.message, style: const TextStyle(color: AppColors.error)));
        final entries = (state as JournalEntryLoaded).entries;
        final totalDebit = entries.fold(0.0, (s, e) => s + e.debit);
        final totalCredit = entries.fold(0.0, (s, e) => s + e.credit);
        return Column(children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(children: [
              const Spacer(),
              PrimaryButton(label: 'إضافة قيد', icon: Icons.add, onPressed: () => _showAddDialog(context)),
            ]),
          ),
          if (entries.isEmpty)
            const Expanded(child: EmptyState(message: 'لا توجد قيود يومية', icon: Icons.book_outlined))
          else
            Expanded(child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(children: [
                DataTable(
                  headingRowColor: WidgetStateProperty.all(AppColors.surfaceLight),
                  dataRowColor: WidgetStateProperty.all(AppColors.cardBg),
                  border: TableBorder.all(color: AppColors.border), columnSpacing: 24, horizontalMargin: 16,
                  headingTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.primaryLight),
                  dataTextStyle: Theme.of(context).textTheme.bodyMedium,
                  columns: const [DataColumn(label: Text('رقم القيد')), DataColumn(label: Text('البيان')), DataColumn(label: Text('النوع')), DataColumn(label: Text('مدين')), DataColumn(label: Text('دائن'))],
                  rows: entries.map((e) => DataRow(cells: [
                    DataCell(Text(e.entryNumber, style: const TextStyle(fontWeight: FontWeight.w600))),
                    DataCell(SizedBox(width: 200, child: Text(e.description, overflow: TextOverflow.ellipsis))),
                    DataCell(Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.15)), child: Text(_typeText(e.type), style: const TextStyle(fontSize: 12)))),
                    DataCell(Text(e.debit > 0 ? Formatters.currency(e.debit) : '-', style: TextStyle(color: e.debit > 0 ? AppColors.success : AppColors.textSecondary))),
                    DataCell(Text(e.credit > 0 ? Formatters.currency(e.credit) : '-', style: TextStyle(color: e.credit > 0 ? AppColors.error : AppColors.textSecondary))),
                  ])).toList(),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: AppColors.surfaceLight, border: Border.all(color: AppColors.border)),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                    Text('إجمالي المدين: ${Formatters.currency(totalDebit)}', style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.success)),
                    Text('إجمالي الدائن: ${Formatters.currency(totalCredit)}', style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.error)),
                    Text('الرصيد: ${Formatters.currency((totalDebit - totalCredit).abs())}', style: TextStyle(fontWeight: FontWeight.w600, color: totalDebit == totalCredit ? AppColors.success : AppColors.warning)),
                  ]),
                ),
              ]),
            )),
        ]);
      },
    );
  }
}
