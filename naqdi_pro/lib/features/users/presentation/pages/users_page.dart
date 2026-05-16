import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/service_locator.dart';
import '../../../../core/presentation/widgets/search_field.dart';
import '../../../../core/presentation/widgets/primary_button.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/presentation/widgets/confirm_dialog.dart';
import '../../../../core/presentation/widgets/toast_widget.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/user_entity.dart';
import '../bloc/user_bloc.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<UserBloc>()..add(LoadUsersEvent()),
      child: const _UsersView(),
    );
  }
}

class _UsersView extends StatefulWidget {
  const _UsersView();
  @override
  State<_UsersView> createState() => _UsersViewState();
}

class _UsersViewState extends State<_UsersView> {
  final _searchController = TextEditingController();
  List<UserEntity> _allUsers = [];

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  Future<void> _showDialog({UserEntity? item}) async {
    final nameCtrl = TextEditingController(text: item?.fullName ?? '');
    final userCtrl = TextEditingController(text: item?.username ?? '');
    final passCtrl = TextEditingController(text: '');
    final formKey = GlobalKey<FormState>();
    String role = item?.role ?? 'cashier';

    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(textDirection: TextDirection.rtl, child: Dialog(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(key: formKey, child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(item == null ? 'إضافة مستخدم' : 'تعديل مستخدم', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 20),
            TextFormField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'الاسم الكامل'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
            const SizedBox(height: 12),
            TextFormField(controller: userCtrl, decoration: const InputDecoration(labelText: 'اسم المستخدم'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
            const SizedBox(height: 12),
            TextFormField(controller: passCtrl, decoration: InputDecoration(labelText: item == null ? 'كلمة المرور' : 'كلمة المرور (اترك فارغاً بدون تغيير)'), obscureText: true, validator: (v) => item == null && v?.isEmpty == true ? 'مطلوب' : null),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(value: role, decoration: const InputDecoration(labelText: 'الصلاحية'), items: const [DropdownMenuItem(value: 'admin', child: Text('مدير')), DropdownMenuItem(value: 'cashier', child: Text('كاشير'))], onChanged: (v) => role = v ?? 'cashier'),
            const SizedBox(height: 24),
            Row(mainAxisAlignment: MainAxisAlignment.end, children: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
              const SizedBox(width: 12),
              ElevatedButton(onPressed: () { if (formKey.currentState!.validate()) Navigator.pop(ctx, true); }, child: const Text('حفظ')),
            ]),
          ]))),
        ),
      )));
    if (result == true) {
      final entity = UserEntity(id: item?.id ?? '', username: userCtrl.text.trim(), fullName: nameCtrl.text.trim(), role: role);
      if (item == null) {
        context.read<UserBloc>().add(CreateUserEvent(entity, passCtrl.text.trim()));
      } else {
        context.read<UserBloc>().add(UpdateUserEvent(entity, passCtrl.text.isNotEmpty ? passCtrl.text.trim() : null));
      }
      ToastWidget.show(context, item == null ? 'تمت إضافة المستخدم' : 'تم تحديث المستخدم', type: ToastType.success);
    }
  }

  Future<void> _delete(UserEntity item) async {
    if (await ConfirmDialog.show(context, title: 'حذف مستخدم', message: 'هل أنت متأكد من حذف "${item.fullName}"؟') == true) {
      context.read<UserBloc>().add(DeleteUserEvent(item.id));
      ToastWidget.show(context, 'تم حذف المستخدم', type: ToastType.success);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserBloc, UserState>(
      listener: (ctx, state) {
        if (state is UserLoaded) _allUsers = state.users;
      },
      builder: (context, state) {
        if (state is UserLoading || state is UserInitial) {
          return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        }
        if (state is UserError) return Center(child: Text(state.message, style: const TextStyle(color: AppColors.error)));
        final users = (state as UserLoaded).users;
        final query = _searchController.text.trim();
        final filtered = query.isEmpty ? users : users.where((u) => u.fullName.contains(query) || u.username.contains(query)).toList();

        return Column(children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(children: [
              Expanded(child: SearchField(controller: _searchController, onChanged: (_) => setState(() {}))),
              const SizedBox(width: 16),
              PrimaryButton(label: 'إضافة مستخدم', icon: Icons.add, onPressed: () => _showDialog()),
            ]),
          ),
          if (filtered.isEmpty)
            const Expanded(child: EmptyState(message: 'لا يوجد مستخدمين', icon: Icons.people_outline))
          else
            Expanded(child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: DataTable(
                headingRowColor: WidgetStateProperty.all(AppColors.surfaceLight),
                dataRowColor: WidgetStateProperty.all(AppColors.cardBg),
                border: TableBorder.all(color: AppColors.border),
                columnSpacing: 24, horizontalMargin: 16,
                headingTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.primaryLight),
                dataTextStyle: Theme.of(context).textTheme.bodyMedium,
                columns: const [DataColumn(label: Text('الاسم')), DataColumn(label: Text('المستخدم')), DataColumn(label: Text('الصلاحية')), DataColumn(label: Text('الحالة')), DataColumn(label: Text(''))],
                rows: filtered.map((u) => DataRow(cells: [
                  DataCell(Text(u.fullName)),
                  DataCell(Text(u.username)),
                  DataCell(Text(u.role == 'admin' ? 'مدير' : 'كاشير')),
                  DataCell(Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: (u.isActive ? AppColors.success : AppColors.error).withOpacity(0.15), border: Border.all(color: u.isActive ? AppColors.success : AppColors.error)),
                    child: Text(u.isActive ? 'نشط' : 'غير نشط', style: TextStyle(fontSize: 12, color: u.isActive ? AppColors.success : AppColors.error)),
                  )),
                  DataCell(Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(icon: const Icon(Icons.edit, size: 18, color: AppColors.primaryLight), onPressed: () => _showDialog(item: u)),
                    IconButton(icon: const Icon(Icons.delete, size: 18, color: AppColors.error), onPressed: () => _delete(u)),
                  ])),
                ])).toList(),
              ),
            )),
        ]);
      },
    );
  }
}
