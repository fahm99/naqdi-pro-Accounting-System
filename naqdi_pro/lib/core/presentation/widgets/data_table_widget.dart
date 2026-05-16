import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class DataTableWidget extends StatelessWidget {
  final List<String> columns;
  final List<List<String>> rows;
  final VoidCallback? onAdd;
  final String? addLabel;

  const DataTableWidget({
    super.key,
    required this.columns,
    required this.rows,
    this.onAdd,
    this.addLabel,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStateProperty.all(AppColors.surfaceLight),
        dataRowColor: WidgetStateProperty.all(AppColors.cardBg),
        border: TableBorder.all(color: AppColors.border),
        columnSpacing: 24,
        horizontalMargin: 16,
        headingTextStyle: Theme.of(context).textTheme.labelLarge?.copyWith(
          color: AppColors.primaryLight,
        ),
        dataTextStyle: Theme.of(context).textTheme.bodyMedium,
        columns: [
          ...columns.map((col) => DataColumn(label: Text(col))),
          if (onAdd != null || addLabel != null)
            const DataColumn(label: Text('')),
        ],
        rows: [
          for (final row in rows)
            DataRow(cells: [
              for (final cell in row)
                DataCell(Text(cell)),
              if (onAdd != null || addLabel != null)
                DataCell(
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_vert, color: AppColors.textSecondary),
                    color: AppColors.surface,
                    onSelected: (value) {},
                    itemBuilder: (_) => [
                      const PopupMenuItem(value: 'edit', child: Text('تعديل')),
                      const PopupMenuItem(value: 'delete', child: Text('حذف', style: TextStyle(color: AppColors.error))),
                    ],
                  ),
                ),
            ]),
          if (rows.isEmpty)
            DataRow(cells: [
              DataCell(Container(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: const Text('لا توجد بيانات', textAlign: TextAlign.center),
              )),
            ]),
        ],
      ),
    );
  }
}
