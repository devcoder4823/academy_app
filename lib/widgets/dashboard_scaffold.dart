import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../screens/login_screen.dart';
import '../models/nav_item.dart';

/// Common app-bar + drawer + logout behavior shared by every role's
/// dashboard, so navigation and logout work identically no matter which
/// dashboard the user is on.
class DashboardScaffold extends StatelessWidget {
  final String title;
  final String sessionId;
  final String role;
  final Widget body;
  final Color? appBarColor;
  final List<NavItem> navItems;

  const DashboardScaffold({
    super.key,
    required this.title,
    required this.sessionId,
    required this.role,
    required this.body,
    this.navItems = const [],
    this.appBarColor,
  });

  Future<void> _handleLogout(BuildContext context) async {
    await AuthService.logout(sessionId);
    if (!context.mounted) return;

    // Clear the whole navigation stack so the back button can't return
    // to a dashboard after logging out.
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleItems = navItems.where((item) => item.isVisibleFor(role)).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: appBarColor,
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () => _handleLogout(context),
          ),
        ],
      ),
      drawer: visibleItems.isEmpty
          ? null
          : Drawer(
              child: SafeArea(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    DrawerHeader(
                      decoration: BoxDecoration(color: appBarColor ?? const Color(0xFF3457D5)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Icon(Icons.account_circle, color: Colors.white, size: 40),
                          const SizedBox(height: 8),
                          Text(
                            role[0].toUpperCase() + role.substring(1),
                            style: const TextStyle(color: Colors.white, fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                    for (final item in visibleItems)
                      ListTile(
                        leading: Icon(item.icon),
                        title: Text(item.title),
                        onTap: () {
                          Navigator.of(context).pop(); // close drawer first
                          item.onTap();
                        },
                      ),
                  ],
                ),
              ),
            ),
      body: body,
    );
  }
}