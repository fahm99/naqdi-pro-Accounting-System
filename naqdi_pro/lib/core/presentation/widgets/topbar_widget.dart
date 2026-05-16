import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class TopBarWidget extends StatelessWidget {
  final String title;
  final String userName;
  final String userRole;
  final VoidCallback onLogout;

  const TopBarWidget({
    super.key,
    required this.title,
    required this.userName,
    required this.userRole,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: AppColors.appBarBg,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              border: Border.all(color: AppColors.primary),
            ),
            child: Text(
              userRole == 'admin' ? 'مدير' : 'كاشير',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.primaryLight,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Text(userName, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(width: 16),
          IconButton(
            icon: const Icon(Icons.logout, color: AppColors.textSecondary),
            onPressed: onLogout,
            tooltip: 'تسجيل خروج',
          ),
        ],
      ),
    );
  }
}
