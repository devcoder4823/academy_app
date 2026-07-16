import 'package:supabase_flutter/supabase_flutter.dart';

/// Result of a login attempt.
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

/// Result of a registration attempt.
class RegisterResult {
  final bool success;
  final String message;

  RegisterResult({required this.success, required this.message});
}

/// Result of a password reset attempt.
class ResetPasswordResult {
  final bool success;
  final String message;

  ResetPasswordResult({required this.success, required this.message});
}

class AuthService {
  static final _supabase = Supabase.instance.client;

  // Supabase Auth is email-based, but our UI is username-based.
  // We map username -> a fake internal email so users never see this.
  static String _usernameToEmail(String username) =>
      '${username.trim().toLowerCase()}@academyapp.com';

  /// Registers a new user: creates the Supabase Auth account, then inserts
  /// a matching row into the `profiles` table with username + role.
  static Future<RegisterResult> register(
    String username,
    String password, {
    String role = 'user',
  }) async {
    try {
      final email = _usernameToEmail(username);

      final authResponse = await _supabase.auth.signUp(
        email: email,
        password: password,
      );

      final user = authResponse.user;
      if (user == null) {
        return RegisterResult(
          success: false,
          message: 'Registration failed. Please try again.',
        );
      }

      // Insert the profile row (username + role) linked to this user's id.
      await _supabase.from('profiles').insert({
        'id': user.id,
        'username': username.trim(),
        'role': role,
      });

      return RegisterResult(
        success: true,
        message: 'Account created successfully. You can now log in.',
      );
    } on AuthException catch (e) {
      return RegisterResult(success: false, message: e.message);
    } on PostgrestException catch (e) {
      // Most common case: username already taken (unique constraint).
      if (e.code == '23505') {
        return RegisterResult(
          success: false,
          message: 'That username is already taken.',
        );
      }
      return RegisterResult(success: false, message: e.message);
    } catch (_) {
      return RegisterResult(
        success: false,
        message: 'Could not reach the server. Check your connection and try again.',
      );
    }
  }

  /// Logs in with username + password via Supabase Auth, then fetches the
  /// user's role from the `profiles` table.
  static Future<LoginResult> login(String username, String password) async {
    try {
      final email = _usernameToEmail(username);

      final authResponse = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      final user = authResponse.user;
      if (user == null) {
        return LoginResult(
          success: false,
          message: 'Invalid username or password.',
        );
      }

      // Fetch role + username from the profiles table.
      final profile = await _supabase
          .from('profiles')
          .select('username, role')
          .eq('id', user.id)
          .single();

      return LoginResult(
        success: true,
        sessionId: authResponse.session?.accessToken ?? '',
        username: profile['username'] as String? ?? username.trim(),
        role: profile['role'] as String? ?? 'user',
      );
    } on AuthException catch (_) {
      return LoginResult(
        success: false,
        message: 'Invalid username or password.',
      );
    } catch (_) {
      return LoginResult(
        success: false,
        message: 'Could not reach the server. Check your connection and try again.',
      );
    }
  }

  /// Logs out the current Supabase Auth session.
  static Future<void> logout(String sessionId) async {
    try {
      await _supabase.auth.signOut();
    } catch (_) {
      // Ignore — local logout still proceeds regardless.
    }
  }

  /// Sends a password reset. Supabase requires a real email for this flow,
  /// so this uses the same internal mapped email as login/register.
  static Future<ResetPasswordResult> resetPassword(
    String username,
    String newPassword,
  ) async {
    try {
      final email = _usernameToEmail(username);
      await _supabase.auth.resetPasswordForEmail(email);

      return ResetPasswordResult(
        success: true,
        message:
            'If that username exists, a password reset link has been sent.',
      );
    } catch (_) {
      return ResetPasswordResult(
        success: false,
        message: 'Could not reach the server. Check your connection and try again.',
      );
    }
  }
}