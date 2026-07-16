import 'package:flutter/material.dart';
import '../widgets/dashboard_scaffold.dart';
import '../models/nav_item.dart';

class UserDashboardScreen extends StatelessWidget {
  final String username;
  final String sessionId;

  const UserDashboardScreen({
    super.key,
    required this.username,
    required this.sessionId,
  });

  @override
  Widget build(BuildContext context) {
    return DashboardScaffold(
      title: 'User Dashboard',
      sessionId: sessionId,
      role: 'user',
      appBarColor: const Color(0xFF3457D5),
      navItems: [
        NavItem(
          title: 'Profile',
          icon: Icons.person_outline,
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profile screen coming soon')),
          ),
        ),
        NavItem(
          title: 'Settings',
          icon: Icons.settings_outlined,
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Settings screen coming soon')),
          ),
        ),
      ],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.person, color: Color(0xFF3457D5), size: 72),
              const SizedBox(height: 16),
              Text(
                'Welcome, $username',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'This is your dashboard.',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}