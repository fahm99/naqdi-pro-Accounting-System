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
import '../../domain/entities/bond_entity.dart';
import '../bloc/bond_bloc.dart';

class BondsPage extends StatelessWidget {
  const BondsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<BondBloc>()..add(LoadBondsEvent()),
      child: const _BondsView(),
    );
  }
}

class _BondsView extends StatefulWidget {
  const _BondsView();
  @override
  State<_BondsView> createState() => _BondsViewState();
}

class _BondsViewState extends State<_BondsView> {
  final _searchController = TextEditingController();
  String _typeFilter = 'all';
  final List<BondEntity> _allBonds = [];

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  List<BondEntity> _filtered(List<BondEntity> items) {
    var result = _typeFilter == 'all' ? items : items.where((e) => e.type == _typeFilter).toList();
    final q = _searchController.text.trim().toLowerCase();
    if (q.isNotEmpty) result = result.where((e) => e.bondNumber.toLowerCase().contains(q) || (e.customerName?.toLowerCase().contains(q) ?? false)).toList();
    return result;
  }

  String _typeText(String t) => t == 'receivable' ? 'قبض' : 'صرف';

  Future<void> _showDialog({BondEntity? item}) async {
    final numCtrl = TextEditingController(text: item?.bondNumber ?? '');
    final custCtrl = TextEditingController(text: item?.customerName ?? '');
    final amtCtrl = TextEditingController(text: item?.amount.toString() ?? '');
    final dueCtrl = TextEditingController(text: item?.dueDate ?? '');
    final notesCtrl = TextEditingController(text: item?.notes ?? '');
    String type = item?.type ?? 'receivable';
    final formKey = GlobalKey<FormState>();
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(textDirection: TextDirection.rtl, child: Dialog(
        child: Padding(padding: const EdgeInsets.all(24), child: Form(key: formKey, child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(item == null ? 'إضافة سند' : 'تعديل سند', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 20),
          DropdownButtonFormField<String>(value: type, decoration: const InputDecoration(labelText: 'النوع'), items: const [DropdownMenuItem(value: 'receivable', child: Text('سند قبض')), DropdownMenuItem(value: 'payable', child: Text('سند صرف'))], onChanged: (v) { if (v != null) type = v; setState(() {}); }),
          const SizedBox(height: 12), TextFormField(controller: numCtrl, decoration: const InputDecoration(labelText: 'رقم السند'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12), TextFormField(controller: custCtrl, decoration: const InputDecoration(labelText: 'العميل')),
          const SizedBox(height: 12), TextFormField(controller: amtCtrl, decoration: const InputDecoration(labelText: 'المبلغ'), keyboardType: TextInputType.number, validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12), TextFormField(controller: dueCtrl, decoration: const InputDecoration(labelText: 'تاريخ الاستحقاق'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12), TextFormField(controller: notesCtrl, decoration: const InputDecoration(labelText: 'ملاحظات'), maxLines: 2),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
            const SizedBox(width: 12), ElevatedButton(onPressed: () { if (formKey.currentState!.validate()) Navigator.pop(ctx, true); }, child: const Text('حفظ')),
          ]),
        ])))),
      )));
    if (result == true) {
      final entity = BondEntity(id: item?.id ?? '', bondNumber: numCtrl.text.trim(), type: type, customerName: custCtrl.text.trim(), amount: double.tryParse(amtCtrl.text) ?? 0, dueDate: dueCtrl.text.trim(), notes: notesCtrl.text.trim());
      context.read<BondBloc>().add(item == null ? CreateBondEvent(entity) : UpdateBondEvent(entity));
      ToastWidget.show(context, item == null ? 'تمت إضافة السند' : 'تم تحديث السند', type: ToastType.success);
    }
  }

  Future<void> _delete(BondEntity item) async {
    if (await ConfirmDialog.show(context, title: 'حذف سند', message: 'هل أنت متأكد من حذف السند "${item.bondNumber}"؟') == true) {
      context.read<BondBloc>().add(DeleteBondEvent(item.id));
      ToastWidget.show(context, 'تم حذف السند', type: ToastType.success);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BondBloc, BondState>(
      builder: (context, state) {
        if (state is BondLoading || state is BondInitial) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        if (state is BondError) return Center(child: Text(state.message, style: const TextStyle(color: AppColors.error)));
        final items = _filtered((state as BondLoaded).bonds);
        return Column(children: [
          Padding(padding: const EdgeInsets.all(24), child: Row(children: [
            SizedBox(width: 180, child: DropdownButtonFormField<String>(
              value: _typeFilter, decoration: const InputDecoration(labelText: 'النوع', contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
              items: const [DropdownMenuItem(value: 'all', child: Text('الكل')), DropdownMenuItem(value: 'receivable', child: Text('سندات قبض')), DropdownMenuItem(value: 'payable', child: Text('سندات صرف'))],
              onChanged: (v) => setState(() { _typeFilter = v ?? 'all'; }),
            )),
            const SizedBox(width: 16), Expanded(child: SearchField(controller: _searchController, onChanged: (_) => setState(() {}))),
            const SizedBox(width: 16), PrimaryButton(label: 'إضافة سند', icon: Icons.add, onPressed: () => _showDialog()),
          ])),
          if (items.isEmpty) const Expanded(child: EmptyState(message: 'لا توجد سندات', icon: Icons.description_outlined))
          else Expanded(child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 24), child: DataTable(
            headingRowColor: WidgetStateProperty.all(AppColors.surfaceLight),
            dataRowColor: WidgetStateProperty.all(AppColors.cardBg),
            border: TableBorder.all(color: AppColors.border), columnSpacing: 24, horizontalMargin: 16,
            headingTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.primaryLight),
            dataTextStyle: Theme.of(context).textTheme.bodyMedium,
            columns: const [DataColumn(label: Text('رقم السند')), DataColumn(label: Text('النوع')), DataColumn(label: Text('العميل')), DataColumn(label: Text('المبلغ')), DataColumn(label: Text('المتبقي')), DataColumn(label: Text('تاريخ الاستحقاق')), DataColumn(label: Text('الحالة')), DataColumn(label: Text(''))],
            rows: items.map((e) => DataRow(cells: [
              DataCell(Text(e.bondNumber, style: const TextStyle(fontWeight: FontWeight.w600))),
              DataCell(Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: (e.type == 'receivable' ? AppColors.success : AppColors.error).withOpacity(0.15)), child: Text(_typeText(e.type), style: TextStyle(fontSize: 12, color: e.type == 'receivable' ? AppColors.success : AppColors.error)))),
              DataCell(Text(e.customerName ?? '-')),
              DataCell(Text(Formatters.currency(e.amount))),
              DataCell(Text(Formatters.currency(e.remaining), style: TextStyle(color: e.remaining > 0 ? AppColors.warning : AppColors.success))),
              DataCell(Text(e.dueDate)),
              DataCell(Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: (e.status == 'active' ? AppColors.warning : e.status == 'settled' ? AppColors.success : AppColors.error).withOpacity(0.15)), child: Text(e.status == 'active' ? 'نشط' : e.status == 'settled' ? 'مسدد' : 'متأخر', style: TextStyle(fontSize: 12, color: e.status == 'active' ? AppColors.warning : e.status == 'settled' ? AppColors.success : AppColors.error)))),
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
