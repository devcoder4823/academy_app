import 'package:flutter/material.dart';
import '../widgets/dashboard_scaffold.dart';
import '../models/nav_item.dart';

class ModeratorDashboardScreen extends StatelessWidget {
  final String username;
  final String sessionId;

  const ModeratorDashboardScreen({
    super.key,
    required this.username,
    required this.sessionId,
  });

  @override
  Widget build(BuildContext context) {
    return DashboardScaffold(
      title: 'Moderator Dashboard',
      sessionId: sessionId,
      role: 'moderator',
      appBarColor: Colors.deepPurple,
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
        // Moderator-only items — this is the actual role-visibility test.
        NavItem(
          title: 'Reports',
          icon: Icons.bar_chart_outlined,
          allowedRoles: const ['moderator'],
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Reports screen coming soon')),
          ),
        ),
        NavItem(
          title: 'User Management',
          icon: Icons.admin_panel_settings_outlined,
          allowedRoles: const ['moderator'],
          onTap: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('User Management screen coming soon')),
          ),
        ),
      ],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.shield, color: Colors.deepPurple, size: 72),
              const SizedBox(height: 16),
              Text(
                'Welcome, $username',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'This is your moderator dashboard.',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}