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
import '../../domain/entities/transfer_entity.dart';
import '../bloc/transfer_bloc.dart';

class TransfersPage extends StatelessWidget {
  const TransfersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<TransferBloc>()..add(LoadTransfersEvent()),
      child: const _TransfersView(),
    );
  }
}

class _TransfersView extends StatefulWidget {
  const _TransfersView();
  @override
  State<_TransfersView> createState() => _TransfersViewState();
}

class _TransfersViewState extends State<_TransfersView> {
  final _searchController = TextEditingController();

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  Future<void> _showDialog({TransferEntity? item}) async {
    final numCtrl = TextEditingController(text: item?.transferNumber ?? '');
    final fromCtrl = TextEditingController(text: item?.fromAccount ?? '');
    final toCtrl = TextEditingController(text: item?.toAccount ?? '');
    final amtCtrl = TextEditingController(text: item?.amount.toString() ?? '');
    final descCtrl = TextEditingController(text: item?.description ?? '');
    final formKey = GlobalKey<FormState>();
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(textDirection: TextDirection.rtl, child: Dialog(
        child: Padding(padding: const EdgeInsets.all(24), child: Form(key: formKey, child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('تحويل مالي جديد', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 20),
          TextFormField(controller: numCtrl, decoration: const InputDecoration(labelText: 'رقم التحويل'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12), TextFormField(controller: fromCtrl, decoration: const InputDecoration(labelText: 'من حساب'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12), TextFormField(controller: toCtrl, decoration: const InputDecoration(labelText: 'إلى حساب'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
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
      final entity = TransferEntity(id: '', transferNumber: numCtrl.text.trim(), fromAccount: fromCtrl.text.trim(), toAccount: toCtrl.text.trim(), amount: double.tryParse(amtCtrl.text) ?? 0, description: descCtrl.text.trim());
      context.read<TransferBloc>().add(CreateTransferEvent(entity));
      ToastWidget.show(context, 'تمت إضافة التحويل', type: ToastType.success);
    }
  }

  Future<void> _delete(TransferEntity item) async {
    if (await ConfirmDialog.show(context, title: 'حذف تحويل', message: 'هل أنت متأكد من حذف التحويل "${item.transferNumber}"؟') == true) {
      context.read<TransferBloc>().add(DeleteTransferEvent(item.id));
      ToastWidget.show(context, 'تم حذف التحويل', type: ToastType.success);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TransferBloc, TransferState>(
      builder: (context, state) {
        if (state is TransferLoading || state is TransferInitial) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        if (state is TransferError) return Center(child: Text(state.message, style: const TextStyle(color: AppColors.error)));
        final items = (state as TransferLoaded).transfers;
        final q = _searchController.text.trim().toLowerCase();
        final filtered = q.isEmpty ? items : items.where((e) => e.transferNumber.toLowerCase().contains(q) || e.fromAccount.contains(q) || e.toAccount.contains(q)).toList();
        return Column(children: [
          Padding(padding: const EdgeInsets.all(24), child: Row(children: [
            Expanded(child: SearchField(controller: _searchController, onChanged: (_) => setState(() {}))),
            const SizedBox(width: 16), PrimaryButton(label: 'تحويل جديد', icon: Icons.add, onPressed: () => _showDialog()),
          ])),
          if (filtered.isEmpty) const Expanded(child: EmptyState(message: 'لا توجد تحويلات مالية', icon: Icons.swap_horiz_outlined))
          else Expanded(child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 24), child: DataTable(
            headingRowColor: WidgetStateProperty.all(AppColors.surfaceLight),
            dataRowColor: WidgetStateProperty.all(AppColors.cardBg),
            border: TableBorder.all(color: AppColors.border), columnSpacing: 24, horizontalMargin: 16,
            headingTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.primaryLight),
            dataTextStyle: Theme.of(context).textTheme.bodyMedium,
            columns: const [DataColumn(label: Text('رقم التحويل')), DataColumn(label: Text('من')), DataColumn(label: Text('إلى')), DataColumn(label: Text('المبلغ')), DataColumn(label: Text('التاريخ')), DataColumn(label: Text(''))],
            rows: filtered.map((e) => DataRow(cells: [
              DataCell(Text(e.transferNumber, style: const TextStyle(fontWeight: FontWeight.w600))),
              DataCell(Text(e.fromAccount)), DataCell(Text(e.toAccount)),
              DataCell(Text(Formatters.currency(e.amount), style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.primaryLight))),
              const DataCell(Text('')), // date not stored in entity but ok
              DataCell(Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(icon: const Icon(Icons.delete, size: 18, color: AppColors.error), onPressed: () => _delete(e)),
              ])),
            ])).toList(),
          ))),
        ]);
      },
    );
  }
}
