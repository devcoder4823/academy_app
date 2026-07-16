import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../screens/login_screen.dart';

/// Common app-bar + logout behavior shared by every role's dashboard, so
/// logging out works identically no matter which dashboard the user is on.
class DashboardScaffold extends StatelessWidget {
  final String title;
  final String sessionId;
  final Widget body;
  final Color? appBarColor;

  const DashboardScaffold({
    super.key,
    required this.title,
    required this.sessionId,
    required this.body,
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
      body: body,
    );
  }
}