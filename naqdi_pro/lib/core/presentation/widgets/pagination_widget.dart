import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class PaginationWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const PaginationWidget({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.onPrevious,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('المجموع: $totalItems', style: Theme.of(context).textTheme.bodyMedium),
        Row(
          children: [
            Text('صفحة $currentPage من $totalPages', style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: currentPage > 1 ? onPrevious : null,
              color: AppColors.textSecondary,
            ),
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: currentPage < totalPages ? onNext : null,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ],
    );
  }
}
