import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {});
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: AppTheme.goldGradient,
                ),
                child: const Icon(Icons.account_balance, size: 80, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 24),
              const Text('نقدي برو', style: TextStyle(
                fontFamily: 'PlayfairDisplay',
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              )),
              const SizedBox(height: 8),
              const Text('نظام المحاسبة المالية', style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              )),
              const SizedBox(height: 48),
              const CircularProgressIndicator(color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}
