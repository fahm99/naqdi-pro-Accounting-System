import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../config/service_locator.dart';
import '../../../../core/presentation/widgets/search_field.dart';
import '../../../../core/presentation/widgets/primary_button.dart';
import '../../../../core/presentation/widgets/empty_state.dart';
import '../../../../core/presentation/widgets/confirm_dialog.dart';
import '../../../../core/presentation/widgets/toast_widget.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/product_entity.dart';
import '../bloc/product_bloc.dart';

class ProductsPage extends StatelessWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl<ProductBloc>()..add(LoadProductsEvent()),
      child: const _ProductsView(),
    );
  }
}

class _ProductsView extends StatefulWidget {
  const _ProductsView();
  @override
  State<_ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<_ProductsView> {
  final _searchController = TextEditingController();

  @override
  void dispose() { _searchController.dispose(); super.dispose(); }

  void _search(String q) => context.read<ProductBloc>().add(SearchProductsEvent(q));

  Future<void> _showDialog({ProductEntity? item}) async {
    final nameCtrl = TextEditingController(text: item?.name ?? '');
    final catCtrl = TextEditingController(text: item?.category ?? '');
    final descCtrl = TextEditingController(text: item?.description ?? '');
    final purchaseCtrl = TextEditingController(text: item?.purchasePrice.toString() ?? '');
    final saleCtrl = TextEditingController(text: item?.salePrice.toString() ?? '');
    final stockCtrl = TextEditingController(text: item?.stock.toString() ?? '');
    final formKey = GlobalKey<FormState>();
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => Directionality(textDirection: TextDirection.rtl, child: Dialog(
        child: Padding(padding: const EdgeInsets.all(24), child: Form(key: formKey, child: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(item == null ? 'إضافة منتج' : 'تعديل منتج', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 20),
          TextFormField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'اسم المنتج'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12), TextFormField(controller: catCtrl, decoration: const InputDecoration(labelText: 'التصنيف'), validator: (v) => v?.isEmpty == true ? 'مطلوب' : null),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: TextFormField(controller: purchaseCtrl, decoration: const InputDecoration(labelText: 'سعر الشراء'), keyboardType: TextInputType.number, validator: (v) => v?.isEmpty == true ? 'مطلوب' : null)),
            const SizedBox(width: 12),
            Expanded(child: TextFormField(controller: saleCtrl, decoration: const InputDecoration(labelText: 'سعر البيع'), keyboardType: TextInputType.number, validator: (v) => v?.isEmpty == true ? 'مطلوب' : null)),
          ]),
          const SizedBox(height: 12), TextFormField(controller: stockCtrl, decoration: const InputDecoration(labelText: 'المخزون'), keyboardType: TextInputType.number),
          const SizedBox(height: 12), TextFormField(controller: descCtrl, decoration: const InputDecoration(labelText: 'الوصف'), maxLines: 2),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.end, children: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
            const SizedBox(width: 12), ElevatedButton(onPressed: () { if (formKey.currentState!.validate()) Navigator.pop(ctx, true); }, child: const Text('حفظ')),
          ]),
        ])))),
      )));
    if (result == true) {
      final entity = ProductEntity(
        id: item?.id ?? '', name: nameCtrl.text.trim(), category: catCtrl.text.trim(),
        purchasePrice: double.tryParse(purchaseCtrl.text) ?? 0, salePrice: double.tryParse(saleCtrl.text) ?? 0,
        stock: int.tryParse(stockCtrl.text) ?? 0, description: descCtrl.text.trim(),
      );
      context.read<ProductBloc>().add(item == null ? CreateProductEvent(entity) : UpdateProductEvent(entity));
      ToastWidget.show(context, item == null ? 'تمت إضافة المنتج' : 'تم تحديث المنتج', type: ToastType.success);
    }
  }

  Future<void> _delete(ProductEntity item) async {
    if (await ConfirmDialog.show(context, title: 'حذف منتج', message: 'هل أنت متأكد من حذف "${item.name}"؟') == true) {
      context.read<ProductBloc>().add(DeleteProductEvent(item.id));
      ToastWidget.show(context, 'تم حذف المنتج', type: ToastType.success);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        if (state is ProductLoading || state is ProductInitial) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        if (state is ProductError) return Center(child: Text(state.message, style: const TextStyle(color: AppColors.error)));
        final items = (state as ProductLoaded).products;
        return Column(children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(children: [
              Expanded(child: SearchField(controller: _searchController, onChanged: _search)),
              const SizedBox(width: 16),
              PrimaryButton(label: 'إضافة منتج', icon: Icons.add, onPressed: () => _showDialog()),
            ]),
          ),
          if (items.isEmpty) const Expanded(child: EmptyState(message: 'لا يوجد منتجات', icon: Icons.inventory_2_outlined))
          else Expanded(child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 24), child: DataTable(
            headingRowColor: WidgetStateProperty.all(AppColors.surfaceLight),
            dataRowColor: WidgetStateProperty.all(AppColors.cardBg),
            border: TableBorder.all(color: AppColors.border), columnSpacing: 24, horizontalMargin: 16,
            headingTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.primaryLight),
            dataTextStyle: Theme.of(context).textTheme.bodyMedium,
            columns: const [DataColumn(label: Text('الاسم')), DataColumn(label: Text('التصنيف')), DataColumn(label: Text('سعر الشراء')), DataColumn(label: Text('سعر البيع')), DataColumn(label: Text('المخزون')), DataColumn(label: Text(''))],
            rows: items.map((e) => DataRow(cells: [
              DataCell(Text(e.name)), DataCell(Text(e.category)),
              DataCell(Text('${e.purchasePrice.toStringAsFixed(2)} ر.س')), DataCell(Text('${e.salePrice.toStringAsFixed(2)} ر.س')),
              DataCell(Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: (e.stock > 10 ? AppColors.success : (e.stock > 0 ? AppColors.warning : AppColors.error)).withOpacity(0.15)),
                child: Text(e.stock.toString(), style: TextStyle(color: e.stock > 10 ? AppColors.success : (e.stock > 0 ? AppColors.warning : AppColors.error))),
              )),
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
