import 'dart:convert';
import 'package:http/http.dart' as http;

/// Result of a login attempt against the admin panel's /api/login endpoint.
class LoginResult {
  final bool success;
  final String? sessionId;
  final String? username;
  final String? role;
  final String? message;

  LoginResult({
    required this.success,
    this.sessionId,
    this.username,
    this.role,
    this.message,
  });
}

/// Result of a password reset attempt against /api/reset-password.
class ResetPasswordResult {
  final bool success;
  final String message;

  ResetPasswordResult({required this.success, required this.message});
}

class AuthService {
  // Point this at your admin server.
  //   - Android emulator, server running on the same dev machine: 10.0.2.2
  //   - iOS simulator, server on the same dev machine:            localhost
  //   - Physical phone (Android or iOS) on the same Wi-Fi:        your machine's LAN IP, e.g. 192.168.1.50
  static const String baseUrl = 'http://10.0.2.2:3000';
  // static const String baseUrl = 'http://localhost:3000';

  /// Calls POST /api/login. On success, returns a LoginResult with the
  /// session_id and user info. On failure, returns a LoginResult with
  /// success=false and a message to show the user.
  static Future<LoginResult> login(String username, String password) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/api/login'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'username': username, 'password': password}),
          )
          .timeout(const Duration(seconds: 10));

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200 && data['success'] == true) {
        final user = data['user'] as Map<String, dynamic>?;
        return LoginResult(
          success: true,
          sessionId: data['session_id'] as String?,
          username: user?['username'] as String?,
          role: user?['role'] as String?,
        );
      }

      return LoginResult(
        success: false,
        message: (data['message'] as String?) ?? 'Invalid username or password.',
      );
    } catch (_) {
      return LoginResult(
        success: false,
        message: 'Could not reach the server. Check your connection and try again.',
      );
    }
  }

  /// Calls POST /api/logout to invalidate the session server-side.
  /// Failures are swallowed on purpose — the app logs the user out locally
  /// regardless of whether the server call succeeds (e.g. if offline).
  static Future<void> logout(String sessionId) async {
    try {
      await http
          .post(
            Uri.parse('$baseUrl/api/logout'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'session_id': sessionId}),
          )
          .timeout(const Duration(seconds: 10));
    } catch (_) {
      // Ignore — local logout still proceeds.
    }
  }

  /// Calls POST /api/reset-password. The username must match an existing
  /// account exactly (this is the "forgot password" flow — no email/OTP
  /// verification, just the username + a new password).
  static Future<ResetPasswordResult> resetPassword(
    String username,
    String newPassword,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse('$baseUrl/api/reset-password'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'username': username,
              'new_password': newPassword,
            }),
          )
          .timeout(const Duration(seconds: 10));

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      return ResetPasswordResult(
        success: data['success'] == true,
        message: (data['message'] as String?) ??
            (data['success'] == true
                ? 'Your password has been reset successfully.'
                : 'Could not reset your password.'),
      );
    } catch (_) {
      return ResetPasswordResult(
        success: false,
        message: 'Could not reach the server. Check your connection and try again.',
      );
    }
  }
}