import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/presentation/widgets/sidebar_widget.dart';
import '../../core/presentation/widgets/topbar_widget.dart';
import '../../core/presentation/widgets/footer_widget.dart';

class MainShell extends StatefulWidget {
  final Widget child;
  final String currentRoute;
  final String userName;
  final String userRole;
  final VoidCallback onLogout;
  final String title;

  const MainShell({
    super.key,
    required this.child,
    required this.currentRoute,
    required this.userName,
    required this.userRole,
    required this.onLogout,
    required this.title,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Row(
        children: [
          SidebarWidget(
            currentRoute: widget.currentRoute,
            onNavigate: (route) {},
          ),
          Expanded(
            child: Column(
              children: [
                TopBarWidget(
                  title: widget.title,
                  userName: widget.userName,
                  userRole: widget.userRole,
                  onLogout: widget.onLogout,
                ),
                Expanded(
                  child: Container(
                    color: AppColors.scaffoldBg,
                    child: widget.child,
                  ),
                ),
                const FooterWidget(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
