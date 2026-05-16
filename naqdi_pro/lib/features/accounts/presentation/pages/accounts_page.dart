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
import '../../domain/entities/account_entity.dart';
import '../bloc/account_bloc.dart';

class AccountsPage extends StatelessWidget {
  const AccountsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<AccountBloc>()..add(LoadAccountsEvent()),
      child: const _AccountsView(),
    );
  }
}

class _AccountsView extends StatefulWidget {
  const _AccountsView();
  @override
  State<_AccountsView> createState() => _AccountsViewState();
}

class _AccountsViewState extends State<_AccountsView> {
  final _searchController = TextEditingController();

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  String _typeText(String t) => switch (t) { 'cash' => 'نقدي', 'bank' => 'بنكي', 'safe' => 'خزنة', _ => 'آخر' };

  Future<void> _showDialog({AccountEntity? item}) async {
    final nameCtrl = TextEditingController(text: item?.name ?? '');
    final descCtrl = TextEditingController(text: item?.description ?? '');
    final balCtrl = TextEditingController(text: item?.balance.toString() ?? '');
    String type = item?.type ?? 'cash';
    final formKey = GlobalKey<FormState>();
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(textDirection: TextDirection.rtl, child: Dialog(
        child: Padding(padding: const EdgeInsets.all(24), child: Form(key: formKey, child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(item == null ? 'إضافة حساب' : 'تعديل حساب', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 20),
          TextFormField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'اسم الحساب'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(value: type, decoration: const InputDecoration(labelText: 'النوع'), items: const [
            DropdownMenuItem(value: 'cash', child: Text('نقدي')), DropdownMenuItem(value: 'bank', child: Text('بنكي')), DropdownMenuItem(value: 'safe', child: Text('خزنة')), DropdownMenuItem(value: 'other', child: Text('آخر')),
          ], onChanged: (v) { if (v != null) type = v; setState(() {}); }),
          const SizedBox(height: 12), TextFormField(controller: balCtrl, decoration: const InputDecoration(labelText: 'الرصيد الافتتاحي'), keyboardType: TextInputType.number),
          const SizedBox(height: 12), TextFormField(controller: descCtrl, decoration: const InputDecoration(labelText: 'الوصف'), maxLines: 2),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
            const SizedBox(width: 12), ElevatedButton(onPressed: () { if (formKey.currentState!.validate()) Navigator.pop(ctx, true); }, child: const Text('حفظ')),
          ]),
        ]))),
      )));
    if (result == true) {
      final entity = AccountEntity(id: item?.id ?? '', name: nameCtrl.text.trim(), type: type, balance: double.tryParse(balCtrl.text) ?? 0, description: descCtrl.text.trim());
      if (item == null) { context.read<AccountBloc>().add(CreateAccountEvent(entity)); } else { context.read<AccountBloc>().add(UpdateAccountEvent(entity)); }
      ToastWidget.show(context, item == null ? 'تمت إضافة الحساب' : 'تم تحديث الحساب', type: ToastType.success);
    }
  }

  Future<void> _delete(AccountEntity item) async {
    if (await ConfirmDialog.show(context, title: 'حذف حساب', message: 'هل أنت متأكد من حذف "${item.name}"؟') == true) {
      context.read<AccountBloc>().add(DeleteAccountEvent(item.id));
      ToastWidget.show(context, 'تم الحذف', type: ToastType.success);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountBloc, AccountState>(
      builder: (context, state) {
        if (state is AccountLoading || state is AccountInitial) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        if (state is AccountError) return Center(child: Text(state.message, style: const TextStyle(color: AppColors.error)));
        final items = (state as AccountLoaded).accounts;
        final q = _searchController.text.trim().toLowerCase();
        final filtered = q.isEmpty ? items : items.where((e) => e.name.contains(q) || e.type.contains(q)).toList();
        return Column(children: [
          Padding(padding: const EdgeInsets.all(24), child: Row(children: [
            Expanded(child: SearchField(controller: _searchController, onChanged: (_) => setState(() {}))),
            const SizedBox(width: 16), PrimaryButton(label: 'إضافة حساب', icon: Icons.add, onPressed: () => _showDialog()),
          ])),
          if (filtered.isEmpty) const Expanded(child: EmptyState(message: 'لا توجد حسابات', icon: Icons.account_balance_wallet_outlined))
          else Expanded(child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 24), child: DataTable(
            headingRowColor: WidgetStateProperty.all(AppColors.surfaceLight),
            dataRowColor: WidgetStateProperty.all(AppColors.cardBg),
            border: TableBorder.all(color: AppColors.border), columnSpacing: 24, horizontalMargin: 16,
            headingTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.primaryLight),
            dataTextStyle: Theme.of(context).textTheme.bodyMedium,
            columns: const [DataColumn(label: Text('اسم الحساب')), DataColumn(label: Text('النوع')), DataColumn(label: Text('الرصيد')), DataColumn(label: Text(''))],
            rows: filtered.map((e) => DataRow(cells: [
              DataCell(Text(e.name)),
              DataCell(Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.15)), child: Text(_typeText(e.type), style: const TextStyle(fontSize: 12)))),
              DataCell(Text(Formatters.currency(e.balance), style: TextStyle(fontWeight: FontWeight.w600, color: e.balance >= 0 ? AppColors.success : AppColors.error))),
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
