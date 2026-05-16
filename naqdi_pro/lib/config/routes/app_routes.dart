import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/users/presentation/pages/users_page.dart';
import '../../features/customers/presentation/pages/customers_page.dart';
import '../../features/products/presentation/pages/products_page.dart';
import '../../features/sales/presentation/pages/sales_page.dart';
import '../../features/purchases/presentation/pages/purchases_page.dart';
import '../../features/bonds/presentation/pages/bonds_page.dart';
import '../../features/transfers/presentation/pages/transfers_page.dart';
import '../../features/damaged/presentation/pages/damaged_page.dart';
import '../../features/expenses/presentation/pages/expenses_page.dart';
import '../../features/accounts/presentation/pages/accounts_page.dart';
import '../../features/general_accounts/presentation/pages/general_accounts_page.dart';
import '../../features/reports/presentation/pages/reports_page.dart';
import '../../features/zakat/presentation/pages/zakat_page.dart';
import '../../features/settings/presentation/pages/settings_page.dart';
import '../../core/presentation/main_shell.dart';

class AppRoutes {
  static final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');
  static final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

  static GoRouter router(AuthCubit authCubit) {
    final authNotifier = ValueNotifier<AuthState>(authCubit.state);
    authCubit.stream.listen((state) => authNotifier.value = state);

    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: '/splash',
      refreshListenable: authNotifier,
      redirect: (context, state) {
        final authState = authNotifier.value;
        final isLoggedIn = authState.status == AuthStatus.authenticated;
        final isAuthRoute = state.matchedLocation == '/login' || state.matchedLocation == '/splash';

        if (authState.status == AuthStatus.uninitialized) return null;
        if (!isLoggedIn && !isAuthRoute) return '/login';
        if (isLoggedIn && isAuthRoute) return '/dashboard';
        return null;
      },
      routes: [
        GoRoute(
          path: '/splash',
          builder: (_, __) => const SplashPage(),
        ),
        GoRoute(
          path: '/login',
          builder: (context, _) {
            return BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state.status == AuthStatus.authenticated) {
                  context.go('/dashboard');
                }
              },
              builder: (context, state) {
                return LoginPage(
                  isLoading: state.status == AuthStatus.uninitialized,
                  error: state.error,
                  onLogin: (username, password) {
                    context.read<AuthCubit>().login(username, password);
                  },
                );
              },
            );
          },
        ),
        ShellRoute(
          navigatorKey: _shellNavigatorKey,
          builder: (context, state, child) {
            final authState = context.read<AuthCubit>().state;
            final user = authState.user;
            final location = state.matchedLocation;
            return MainShell(
              currentRoute: location,
              userName: user?.fullName ?? user?.username ?? '',
              userRole: user?.role ?? '',
              onLogout: () {
                context.read<AuthCubit>().logout();
              },
              title: _getTitleForRoute(location),
              child: child,
            );
          },
          routes: [
            GoRoute(path: '/dashboard', builder: (_, __) => const DashboardPage()),
            GoRoute(path: '/sales', builder: (_, __) => const SalesPage()),
            GoRoute(path: '/products', builder: (_, __) => const ProductsPage()),
            GoRoute(path: '/customers', builder: (_, __) => const CustomersPage()),
            GoRoute(path: '/purchases', builder: (_, __) => const PurchasesPage()),
            GoRoute(path: '/suppliers', builder: (_, __) => const CustomersPage()),
            GoRoute(path: '/bonds', builder: (_, __) => const BondsPage()),
            GoRoute(path: '/transfers', builder: (_, __) => const TransfersPage()),
            GoRoute(path: '/expenses', builder: (_, __) => const ExpensesPage()),
            GoRoute(path: '/accounts', builder: (_, __) => const AccountsPage()),
            GoRoute(path: '/general-accounts', builder: (_, __) => const GeneralAccountsPage()),
            GoRoute(path: '/reports', builder: (_, __) => const ReportsPage()),
            GoRoute(path: '/zakat', builder: (_, __) => const ZakatPage()),
            GoRoute(path: '/users', builder: (_, __) => const UsersPage()),
            GoRoute(path: '/damaged', builder: (_, __) => const DamagedPage()),
            GoRoute(path: '/settings', builder: (_, __) => const SettingsPage()),
          ],
        ),
      ],
    );
  }

  static String _getTitleForRoute(String location) {
    switch (location) {
      case '/dashboard': return 'لوحة التحكم';
      case '/sales': return 'فواتير المبيعات';
      case '/products': return 'المنتجات';
      case '/customers': return 'العملاء';
      case '/purchases': return 'المشتريات';
      case '/suppliers': return 'الموردين';
      case '/bonds': return 'السندات';
      case '/transfers': return 'التحويلات المالية';
      case '/expenses': return 'المصروفات';
      case '/accounts': return 'الحسابات';
      case '/general-accounts': return 'قيود اليومية';
      case '/reports': return 'التقارير';
      case '/zakat': return 'الزكاة';
      case '/users': return 'المستخدمين';
      case '/damaged': return 'التالف';
      case '/settings': return 'الإعدادات';
      default: return 'نقدي برو';
    }
  }
}
