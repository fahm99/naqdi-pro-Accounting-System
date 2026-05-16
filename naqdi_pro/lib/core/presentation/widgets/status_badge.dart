import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class StatusBadge extends StatelessWidget {
  final String label;
  final Color? color;

  const StatusBadge({super.key, required this.label, this.color});

  factory StatusBadge.completed() => const StatusBadge(label: 'مكتمل', color: AppColors.success);
  factory StatusBadge.pending() => const StatusBadge(label: 'معلق', color: AppColors.warning);
  factory StatusBadge.cancelled() => const StatusBadge(label: 'ملغي', color: AppColors.error);
  factory StatusBadge.active() => const StatusBadge(label: 'نشط', color: AppColors.success);
  factory StatusBadge.settled() => const StatusBadge(label: 'مسدد', color: AppColors.info);
  factory StatusBadge.overdue() => const StatusBadge(label: 'متأخر', color: AppColors.error);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: (color ?? AppColors.primary).withOpacity(0.15),
        border: Border.all(color: color ?? AppColors.primary),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color ?? AppColors.primary,
        ),
      ),
    );
  }
}
