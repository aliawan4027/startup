import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_application_1/models/user.dart';

/// Local authentication service
/// NOTE: This is a temporary implementation using local storage.
/// Firebase Auth will replace this in production.
class AuthService {
  static const String _usersKey = 'app_users';
  static const String _currentUserKey = 'current_user';

  /// Register a new user with email and password
  /// Returns success message or error
  static Future<Map<String, dynamic>> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      if (kIsWeb) {
        return await _webSignUp(email: email, password: password, name: name);
      } else {
        return await _mobileSignUp(
          email: email,
          password: password,
          name: name,
        );
      }
    } catch (e) {
      return {'success': false, 'message': 'Registration failed: $e'};
    }
  }

  /// Sign in user with email and password
  /// Returns success message and user data if successful
  static Future<Map<String, dynamic>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      if (kIsWeb) {
        return await _webSignIn(email: email, password: password);
      } else {
        return await _mobileSignIn(email: email, password: password);
      }
    } catch (e) {
      return {'success': false, 'message': 'Sign in failed: $e'};
    }
  }

  /// Get current logged-in user
  static Future<User?> getCurrentUser() async {
    try {
      if (kIsWeb) {
        return await _webGetCurrentUser();
      } else {
        return await _mobileGetCurrentUser();
      }
    } catch (e) {
      return null;
    }
  }

  /// Sign out current user
  static Future<void> signOut() async {
    try {
      if (kIsWeb) {
        await _webSignOut();
      } else {
        await _mobileSignOut();
      }
    } catch (e) {
      // Handle error silently for now
    }
  }

  /// Mock forgot password functionality
  /// In production, this will send actual reset emails
  static Future<Map<String, dynamic>> forgotPassword(String email) async {
    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    return {
      'success': true,
      'message': 'Password reset link sent to $email (mock)',
    };
  }

  // Mobile implementation using SharedPreferences
  static Future<Map<String, dynamic>> _mobileSignUp({
    required String email,
    required String password,
    required String name,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey) ?? '[]';
    final List<dynamic> usersList = json.decode(usersJson);

    // Check if user already exists
    if (usersList.any((user) => user['email'] == email)) {
      return {'success': false, 'message': 'Email already registered'};
    }

    // Create new user
    final newUser = User(
      email: email,
      password: password, // In production, hash this password
      name: name,
      createdAt: DateTime.now(),
    );

    usersList.add(newUser.toJson());
    await prefs.setString(_usersKey, json.encode(usersList));

    return {'success': true, 'message': 'Account created successfully'};
  }

  static Future<Map<String, dynamic>> _mobileSignIn({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final usersJson = prefs.getString(_usersKey) ?? '[]';
    final List<dynamic> usersList = json.decode(usersJson);

    // Find user by email
    final userJson = usersList.firstWhere(
      (user) => user['email'] == email,
      orElse: () => null,
    );

    if (userJson == null) {
      return {'success': false, 'message': 'User not found'};
    }

    // Check password
    if (userJson['password'] != password) {
      return {'success': false, 'message': 'Incorrect password'};
    }

    // Store current user session
    await prefs.setString(_currentUserKey, json.encode(userJson));

    return {
      'success': true,
      'message': 'Sign in successful',
      'user': User.fromJson(userJson),
    };
  }

  static Future<User?> _mobileGetCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final currentUserJson = prefs.getString(_currentUserKey);

    if (currentUserJson == null) return null;

    return User.fromJson(json.decode(currentUserJson));
  }

  static Future<void> _mobileSignOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentUserKey);
  }

  // Web implementation using in-memory storage (for demo purposes)
  static final Map<String, String> _webStorage = {};

  static Future<Map<String, dynamic>> _webSignUp({
    required String email,
    required String password,
    required String name,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final usersJson = _webStorage[_usersKey] ?? '[]';
    final List<dynamic> usersList = json.decode(usersJson);

    // Check if user already exists
    if (usersList.any((user) => user['email'] == email)) {
      return {'success': false, 'message': 'Email already registered'};
    }

    // Create new user
    final newUser = User(
      email: email,
      password: password,
      name: name,
      createdAt: DateTime.now(),
    );

    usersList.add(newUser.toJson());
    _webStorage[_usersKey] = json.encode(usersList);

    return {'success': true, 'message': 'Account created successfully'};
  }

  static Future<Map<String, dynamic>> _webSignIn({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final usersJson = _webStorage[_usersKey] ?? '[]';
    final List<dynamic> usersList = json.decode(usersJson);

    // Find user by email
    final userJson = usersList.firstWhere(
      (user) => user['email'] == email,
      orElse: () => null,
    );

    if (userJson == null) {
      return {'success': false, 'message': 'User not found'};
    }

    // Check password
    if (userJson['password'] != password) {
      return {'success': false, 'message': 'Incorrect password'};
    }

    // Store current user session
    _webStorage[_currentUserKey] = json.encode(userJson);

    return {
      'success': true,
      'message': 'Sign in successful',
      'user': User.fromJson(userJson),
    };
  }

  static Future<User?> _webGetCurrentUser() async {
    final currentUserJson = _webStorage[_currentUserKey];

    if (currentUserJson == null) return null;

    return User.fromJson(json.decode(currentUserJson));
  }

  static Future<void> _webSignOut() async {
    _webStorage.remove(_currentUserKey);
  }
}
