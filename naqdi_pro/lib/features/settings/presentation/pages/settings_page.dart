import 'package:flutter/material.dart';

import '../../../../core/presentation/widgets/toast_widget.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/data/hive_database.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('الإعدادات', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: AppColors.cardBg, border: Border.all(color: AppColors.border)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('عام', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 16),
                _buildSettingRow(context, 'لغة النظام', 'العربية'),
                _buildSettingRow(context, 'العملة', 'ريال سعودي (ر.س)'),
                _buildSettingRow(context, 'تنسيق التاريخ', 'YYYY-MM-DD'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: AppColors.cardBg, border: Border.all(color: AppColors.border)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('البيانات', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      final confirmed = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => Directionality(
                          textDirection: TextDirection.rtl,
                          child: AlertDialog(
                            title: const Text('تحذير'),
                            content: const Text('سيتم حذف جميع البيانات. هل أنت متأكد؟'),
                            actions: [
                              TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('إلغاء')),
                              ElevatedButton(onPressed: () => Navigator.pop(ctx, true), style: ElevatedButton.styleFrom(backgroundColor: AppColors.error), child: const Text('حذف الكل')),
                            ],
                          ),
                        ),
                      );
                      if (confirmed == true) {
                        await HiveDatabase.deleteAll();
                        ToastWidget.show(context, 'تم حذف جميع البيانات', type: ToastType.success);
                      }
                    },
                    icon: const Icon(Icons.delete_forever),
                    label: const Text('حذف جميع البيانات'),
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: AppColors.cardBg, border: Border.all(color: AppColors.border)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('حول النظام', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 16),
                _buildSettingRow(context, 'الإصدار', '1.0.0'),
                _buildSettingRow(context, 'المطور', 'نقدي برو'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingRow(BuildContext context, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(width: 150, child: Text(label, style: const TextStyle(color: AppColors.textSecondary))),
          Text(value, style: const TextStyle(color: AppColors.textPrimary)),
        ],
      ),
    );
  }
}
