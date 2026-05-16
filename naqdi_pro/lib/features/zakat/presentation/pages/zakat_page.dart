import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';


class ZakatPage extends StatelessWidget {
  const ZakatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('حساب الزكاة', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text('احسب الزكاة المستحقة على أموال المنشأة', style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: AppColors.cardBg, border: Border.all(color: AppColors.border)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('معلومات الزكاة', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 16),
                _buildInfoRow('وعاء الزكاة', 'يتم احتساب الزكاة على صافي الأصول'),
                _buildInfoRow('نسبة الزكاة', '2.5%'),
                _buildInfoRow('نصاب الزكاة', 'ما يعادل 85 جرام ذهب'),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.calculate),
                    label: const Text('احتساب الزكاة'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(width: 120, child: Text(label, style: const TextStyle(color: AppColors.primaryLight, fontWeight: FontWeight.w600))),
          const SizedBox(width: 16),
          Text(value, style: const TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}
