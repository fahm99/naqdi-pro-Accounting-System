import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class SidebarWidget extends StatelessWidget {
  final String currentRoute;
  final ValueChanged<String> onNavigate;

  const SidebarWidget({
    super.key,
    required this.currentRoute,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      color: AppColors.sidebarBg,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: AppTheme.goldBorderBottom,
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: AppTheme.goldGradient,
                  ),
                  child: const Icon(Icons.account_balance, color: AppColors.textPrimary, size: 28),
                ),
                const SizedBox(width: 12),
                const Text('نقدي برو', style: TextStyle(
                  fontFamily: 'PlayfairDisplay',
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                )),
              ],
            ),
          ),
          Expanded(child: ListView(padding: EdgeInsets.zero, children: [
            _buildSection('الرئيسية'),
            _buildNavItem(context, 'لوحة التحكم', Icons.dashboard, '/dashboard', isActive: currentRoute == '/dashboard'),
            _buildSection('المبيعات'),
            _buildNavItem(context, 'الفواتير', Icons.receipt_long, '/sales', isActive: currentRoute == '/sales'),
            _buildNavItem(context, 'المنتجات', Icons.inventory_2, '/products', isActive: currentRoute == '/products'),
            _buildNavItem(context, 'العملاء', Icons.people, '/customers', isActive: currentRoute == '/customers'),
            _buildSection('المشتريات'),
            _buildNavItem(context, 'المشتريات', Icons.shopping_cart, '/purchases', isActive: currentRoute == '/purchases'),
            _buildNavItem(context, 'الموردين', Icons.business, '/suppliers', isActive: currentRoute == '/suppliers'),
            _buildSection('المالية'),
            _buildNavItem(context, 'السندات', Icons.description, '/bonds', isActive: currentRoute == '/bonds'),
            _buildNavItem(context, 'التحويلات', Icons.swap_horiz, '/transfers', isActive: currentRoute == '/transfers'),
            _buildNavItem(context, 'المصروفات', Icons.money_off, '/expenses', isActive: currentRoute == '/expenses'),
            _buildNavItem(context, 'الحسابات', Icons.account_balance_wallet, '/accounts', isActive: currentRoute == '/accounts'),
            _buildNavItem(context, 'قيود اليومية', Icons.book, '/general-accounts', isActive: currentRoute == '/general-accounts'),
            _buildSection('التقارير'),
            _buildNavItem(context, 'التقارير', Icons.bar_chart, '/reports', isActive: currentRoute == '/reports'),
            _buildNavItem(context, 'الزكاة', Icons.calculate, '/zakat', isActive: currentRoute == '/zakat'),
            _buildSection('النظام'),
            _buildNavItem(context, 'المستخدمين', Icons.manage_accounts, '/users', isActive: currentRoute == '/users'),
            _buildNavItem(context, 'التالف', Icons.report_problem, '/damaged', isActive: currentRoute == '/damaged'),
            _buildNavItem(context, 'الإعدادات', Icons.settings, '/settings', isActive: currentRoute == '/settings'),
          ])),
        ],
      ),
    );
  }

  Widget _buildSection(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Text(title, style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
        letterSpacing: 1,
      )),
    );
  }

  Widget _buildNavItem(BuildContext context, String label, IconData icon, String route, {bool isActive = false}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary.withOpacity(0.15) : Colors.transparent,
        border: isActive ? const Border(right: BorderSide(color: AppColors.primary, width: 3)) : null,
      ),
      child: ListTile(
        dense: true,
        leading: Icon(icon, size: 20, color: isActive ? AppColors.primaryLight : AppColors.textSecondary),
        title: Text(label, style: TextStyle(
          fontSize: 14,
          color: isActive ? AppColors.primaryLight : AppColors.textSecondary,
        )),
        onTap: () => onNavigate(route),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }
}
