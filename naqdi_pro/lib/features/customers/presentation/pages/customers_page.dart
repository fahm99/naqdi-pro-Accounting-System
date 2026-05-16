import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/service_locator.dart';
import '../../../../core/presentation/widgets/search_field.dart';
import '../../../../core/presentation/widgets/primary_button.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/presentation/widgets/confirm_dialog.dart';
import '../../../../core/presentation/widgets/toast_widget.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/customer_entity.dart';
import '../bloc/customer_bloc.dart';

class CustomersPage extends StatelessWidget {
  const CustomersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<CustomerBloc>()..add(LoadCustomersEvent()),
      child: const _CustomersView(),
    );
  }
}

class _CustomersView extends StatefulWidget {
  const _CustomersView();
  @override
  State<_CustomersView> createState() => _CustomersViewState();
}

class _CustomersViewState extends State<_CustomersView> {
  final _searchController = TextEditingController();

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  void _search(String q) => context.read<CustomerBloc>().add(SearchCustomersEvent(q));

  Future<void> _showDialog({CustomerEntity? item}) async {
    final nameCtrl = TextEditingController(text: item?.name ?? '');
    final phoneCtrl = TextEditingController(text: item?.phone ?? '');
    final addrCtrl = TextEditingController(text: item?.address ?? '');
    final formKey = GlobalKey<FormState>();
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(textDirection: TextDirection.rtl, child: Dialog(
        child: Padding(padding: const EdgeInsets.all(24), child: Form(key: formKey, child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(item == null ? 'إضافة عميل' : 'تعديل عميل', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 20),
          TextFormField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'الاسم'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12), TextFormField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'رقم الجوال')),
          const SizedBox(height: 12), TextFormField(controller: addrCtrl, decoration: const InputDecoration(labelText: 'العنوان'), maxLines: 2),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
            const SizedBox(width: 12), ElevatedButton(onPressed: () { if (formKey.currentState!.validate()) Navigator.pop(ctx, true); }, child: const Text('حفظ')),
          ]),
        ]))),
      )));
    if (result == true) {
      final entity = CustomerEntity(id: item?.id ?? '', name: nameCtrl.text.trim(), phone: phoneCtrl.text.trim(), address: addrCtrl.text.trim(), balance: item?.balance ?? 0);
      context.read<CustomerBloc>().add(item == null ? CreateCustomerEvent(entity) : UpdateCustomerEvent(entity));
      ToastWidget.show(context, item == null ? 'تمت إضافة العميل' : 'تم تحديث العميل', type: ToastType.success);
    }
  }

  Future<void> _delete(CustomerEntity item) async {
    if (await ConfirmDialog.show(context, title: 'حذف عميل', message: 'هل أنت متأكد من حذف "${item.name}"؟') == true) {
      context.read<CustomerBloc>().add(DeleteCustomerEvent(item.id));
      ToastWidget.show(context, 'تم حذف العميل', type: ToastType.success);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CustomerBloc, CustomerState>(
      builder: (context, state) {
        if (state is CustomerLoading || state is CustomerInitial) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        if (state is CustomerError) return Center(child: Text(state.message, style: const TextStyle(color: AppColors.error)));
        final items = (state as CustomerLoaded).customers;
        return Column(children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(children: [
              Expanded(child: SearchField(controller: _searchController, onChanged: _search)),
              const SizedBox(width: 16),
              PrimaryButton(label: 'إضافة عميل', icon: Icons.add, onPressed: () => _showDialog()),
            ]),
          ),
          if (items.isEmpty)
            const Expanded(child: EmptyState(message: 'لا يوجد عملاء', icon: Icons.people_outline))
          else
            Expanded(child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 24), child: DataTable(
              headingRowColor: WidgetStateProperty.all(AppColors.surfaceLight),
              dataRowColor: WidgetStateProperty.all(AppColors.cardBg),
              border: TableBorder.all(color: AppColors.border), columnSpacing: 24, horizontalMargin: 16,
              headingTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.primaryLight),
              dataTextStyle: Theme.of(context).textTheme.bodyMedium,
              columns: const [DataColumn(label: Text('الاسم')), DataColumn(label: Text('الجوال')), DataColumn(label: Text('العنوان')), DataColumn(label: Text('الرصيد')), DataColumn(label: Text(''))],
              rows: items.map((e) => DataRow(cells: [
                DataCell(Text(e.name)), DataCell(Text(e.phone ?? '-')), DataCell(Text(e.address ?? '-')),
                DataCell(Text('${e.balance.toStringAsFixed(2)} ر.س', style: TextStyle(color: e.balance >= 0 ? AppColors.success : AppColors.error))),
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
