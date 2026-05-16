import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'config/routes/app_routes.dart';
import 'config/service_locator.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';

class NaqdiProApp extends StatelessWidget {
  const NaqdiProApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = sl<AuthCubit>();
    final router = AppRoutes.router(authCubit);

    return BlocProvider.value(
      value: authCubit,
      child: MaterialApp.router(
        title: 'نقدي برو',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        routerConfig: router,
        locale: const Locale('ar'),
        supportedLocales: const [Locale('ar')],
      ),
    );
  }
}
