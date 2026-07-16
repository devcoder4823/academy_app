import 'package:flutter/material.dart';
import '../widgets/dashboard_scaffold.dart';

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
      appBarColor: Colors.deepPurple,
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
              // Add moderation tools/content here.
            ],
          ),
        ),
      ),
    );
  }
}