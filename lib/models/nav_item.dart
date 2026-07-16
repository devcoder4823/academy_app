import 'package:flutter/material.dart';

/// A single menu/navigation item, restricted to specific roles.
/// If [allowedRoles] is empty, it's visible to all roles.
class NavItem {
  final String title;
  final IconData icon;
  final List<String> allowedRoles;
  final VoidCallback onTap;

  const NavItem({
    required this.title,
    required this.icon,
    required this.onTap,
    this.allowedRoles = const [],
  });

  /// Whether this item should be shown for the given [role].
  bool isVisibleFor(String role) {
    if (allowedRoles.isEmpty) return true;
    return allowedRoles.contains(role);
  }
}