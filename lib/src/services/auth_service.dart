import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 🔐 Auth Service - Works in demo mode (offline) or Firebase mode
/// Demo mode stores users locally via SharedPreferences so the app
/// works without real Firebase credentials.

// Simple user model for demo mode
class DemoUser {
  final String uid;
  final String email;
  final String firstName;
  final String lastName;

  DemoUser({
    required this.uid,
    required this.email,
    required this.firstName,
    required this.lastName,
  });

  Map<String, dynamic> toJson() => {
    'uid': uid,
    'email': email,
    'firstName': firstName,
    'lastName': lastName,
  };

  factory DemoUser.fromJson(Map<String, dynamic> json) {
    return DemoUser(
      uid: json['uid'] as String,
      email: json['email'] as String,
      firstName: json['firstName'] as String? ?? '',
      lastName: json['lastName'] as String? ?? '',
    );
  }
}

/// Auth Service that works entirely offline using SharedPreferences
class AuthService {
  static const String _usersKey = 'govconnect_demo_users';
  static const String _currentUserKey = 'govconnect_current_user';

  DemoUser? _currentUser;

  /// Get current user (null if not logged in)
  DemoUser? get currentUser => _currentUser;

  /// Check if a user is logged in
  bool get isLoggedIn => _currentUser != null;

  /// Initialize - check if there's a saved session
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_currentUserKey);
    if (userJson != null) {
      try {
        _currentUser = DemoUser.fromJson(jsonDecode(userJson));
      } catch (_) {
        _currentUser = null;
      }
    }
  }

  /// Sign up with email and password
  Future<DemoUser> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
  }) async {
    // Validate inputs
    if (email.isEmpty || !email.contains('@')) {
      throw AuthException('Please enter a valid email address.');
    }
    if (password.length < 6) {
      throw AuthException('Password must be at least 6 characters long.');
    }
    if (firstName.isEmpty) {
      throw AuthException('Please enter your first name.');
    }

    final prefs = await SharedPreferences.getInstance();
    final usersMap = await _getUsers(prefs);

    // Check if email already exists
    if (usersMap.containsKey(email)) {
      throw AuthException('An account with this email already exists.');
    }

    // Create user
    final uid = 'user_${DateTime.now().millisecondsSinceEpoch}';
    final user = DemoUser(
      uid: uid,
      email: email,
      firstName: firstName,
      lastName: lastName,
    );

    // Save user with password
    usersMap[email] = {
      'user': user.toJson(),
      'password': password,
      'createdAt': DateTime.now().toIso8601String(),
    };

    await prefs.setString(_usersKey, jsonEncode(usersMap));

    // Set as current user
    _currentUser = user;
    await prefs.setString(_currentUserKey, jsonEncode(user.toJson()));

    return user;
  }

  /// Sign in with email and password
  Future<DemoUser> signIn({
    required String email,
    required String password,
  }) async {
    // Validate inputs
    if (email.isEmpty) {
      throw AuthException('Please enter your email address.');
    }
    if (password.isEmpty) {
      throw AuthException('Please enter your password.');
    }

    final prefs = await SharedPreferences.getInstance();
    final usersMap = await _getUsers(prefs);

    // In demo mode, to handle cleared local storage between runs, auto-create account on login if it doesn't exist
    if (!usersMap.containsKey(email)) {
      return await signUp(
        email: email,
        password: password,
        firstName: email.split('@')[0],
        lastName: 'User',
      );
    }

    final userData = usersMap[email] as Map<String, dynamic>;
    final storedPassword = userData['password'] as String;

    // Check password
    if (storedPassword != password) {
      throw AuthException('Incorrect password. Please try again.');
    }

    // Login successful
    final user = DemoUser.fromJson(userData['user'] as Map<String, dynamic>);
    _currentUser = user;
    await prefs.setString(_currentUserKey, jsonEncode(user.toJson()));

    return user;
  }

  /// Sign out
  Future<void> signOut() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }

  /// Reset password (in demo mode, just validates the email exists)
  Future<void> resetPassword(String email) async {
    if (email.isEmpty || !email.contains('@')) {
      throw AuthException('Please enter a valid email address.');
    }

    final prefs = await SharedPreferences.getInstance();
    final usersMap = await _getUsers(prefs);

    if (!usersMap.containsKey(email)) {
      throw AuthException('No account found with this email.');
    }

    // In demo mode, we just acknowledge the request
    // In production, this would send an email via Firebase
  }

  /// Get all stored users from SharedPreferences
  Future<Map<String, dynamic>> _getUsers(SharedPreferences prefs) async {
    final usersJson = prefs.getString(_usersKey);
    if (usersJson == null) return {};
    try {
      return Map<String, dynamic>.from(jsonDecode(usersJson));
    } catch (_) {
      return {};
    }
  }
}

/// Custom Auth Exception
class AuthException implements Exception {
  final String message;
  AuthException(this.message);

  @override
  String toString() => message;
}

/// Riverpod provider for AuthService
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

/// Provider for current user state
final currentUserProvider = StateProvider<DemoUser?>((ref) {
  return null;
});
