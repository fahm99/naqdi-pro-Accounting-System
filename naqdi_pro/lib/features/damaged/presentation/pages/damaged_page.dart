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
import '../../domain/entities/damaged_entity.dart';
import '../bloc/damaged_bloc.dart';

class DamagedPage extends StatelessWidget {
  const DamagedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<DamagedBloc>()..add(LoadDamagedEvent()),
      child: const _DamagedView(),
    );
  }
}

class _DamagedView extends StatefulWidget {
  const _DamagedView();
  @override
  State<_DamagedView> createState() => _DamagedViewState();
}

class _DamagedViewState extends State<_DamagedView> {
  final _searchController = TextEditingController();

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  Future<void> _showDialog({DamagedEntity? item}) async {
    final prodCtrl = TextEditingController(text: item?.productName ?? '');
    final qtyCtrl = TextEditingController(text: item?.quantity.toString() ?? '');
    final lossCtrl = TextEditingController(text: item?.lossAmount.toString() ?? '');
    final reasonCtrl = TextEditingController(text: item?.reason ?? '');
    final formKey = GlobalKey<FormState>();
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(textDirection: TextDirection.rtl, child: Dialog(
        child: Padding(padding: const EdgeInsets.all(24), child: Form(key: formKey, child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('تسجيل تالف', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 20),
          TextFormField(controller: prodCtrl, decoration: const InputDecoration(labelText: 'اسم المنتج'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: TextFormField(controller: qtyCtrl, decoration: const InputDecoration(labelText: 'الكمية'), keyboardType: TextInputType.number, validator: (v) => v?.isEmpty == true ? 'مطلوب' : null)),
            const SizedBox(width: 12),
            Expanded(child: TextFormField(controller: lossCtrl, decoration: const InputDecoration(labelText: 'قيمة الخسارة'), keyboardType: TextInputType.number, validator: (v) => v?.isEmpty == true ? 'مطلوب' : null)),
          ]),
          const SizedBox(height: 12), TextFormField(controller: reasonCtrl, decoration: const InputDecoration(labelText: 'السبب'), maxLines: 3, validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
            const SizedBox(width: 12), ElevatedButton(onPressed: () { if (formKey.currentState!.validate()) Navigator.pop(ctx, true); }, child: const Text('حفظ')),
          ]),
        ]))),
      )));
    if (result == true) {
      final entity = DamagedEntity(id: '', productId: '', productName: prodCtrl.text.trim(), quantity: int.tryParse(qtyCtrl.text) ?? 0, lossAmount: double.tryParse(lossCtrl.text) ?? 0, reason: reasonCtrl.text.trim());
      context.read<DamagedBloc>().add(CreateDamagedEvent(entity));
      ToastWidget.show(context, 'تم تسجيل التالف', type: ToastType.success);
    }
  }

  Future<void> _delete(DamagedEntity item) async {
    if (await ConfirmDialog.show(context, title: 'حذف', message: 'هل أنت متأكد؟') == true) {
      context.read<DamagedBloc>().add(DeleteDamagedEvent(item.id));
      ToastWidget.show(context, 'تم الحذف', type: ToastType.success);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DamagedBloc, DamagedState>(
      builder: (context, state) {
        if (state is DamagedLoading || state is DamagedInitial) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        if (state is DamagedError) return Center(child: Text(state.message, style: const TextStyle(color: AppColors.error)));
        final items = (state as DamagedLoaded).items;
        final q = _searchController.text.trim().toLowerCase();
        final filtered = q.isEmpty ? items : items.where((e) => e.productName.contains(q) || e.reason.contains(q)).toList();
        return Column(children: [
          Padding(padding: const EdgeInsets.all(24), child: Row(children: [
            Expanded(child: SearchField(controller: _searchController, onChanged: (_) => setState(() {}))),
            const SizedBox(width: 16), PrimaryButton(label: 'تسجيل تالف', icon: Icons.add, onPressed: () => _showDialog()),
          ])),
          if (filtered.isEmpty) const Expanded(child: EmptyState(message: 'لا توجد منتجات تالفة', icon: Icons.report_problem_outlined))
          else Expanded(child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 24), child: DataTable(
            headingRowColor: WidgetStateProperty.all(AppColors.surfaceLight),
            dataRowColor: WidgetStateProperty.all(AppColors.cardBg),
            border: TableBorder.all(color: AppColors.border), columnSpacing: 24, horizontalMargin: 16,
            headingTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.primaryLight),
            dataTextStyle: Theme.of(context).textTheme.bodyMedium,
            columns: const [DataColumn(label: Text('المنتج')), DataColumn(label: Text('الكمية')), DataColumn(label: Text('الخسارة')), DataColumn(label: Text('السبب')), DataColumn(label: Text(''))],
            rows: filtered.map((e) => DataRow(cells: [
              DataCell(Text(e.productName)),
              DataCell(Text(e.quantity.toString())),
              DataCell(Text(Formatters.currency(e.lossAmount), style: const TextStyle(color: AppColors.error))),
              DataCell(SizedBox(width: 200, child: Text(e.reason, overflow: TextOverflow.ellipsis))),
              DataCell(IconButton(icon: const Icon(Icons.delete, size: 18, color: AppColors.error), onPressed: () => _delete(e))),
            ])).toList(),
          ))),
        ]);
      },
    );
  }
}
