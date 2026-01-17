/// Auth Provider
/// Manages authentication state using Provider pattern
library;
import 'package:flutter/material.dart';
import 'package:stylflo/shared/models/user_model.dart';
import 'package:stylflo/shared/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService;

  bool _isLoading = false;
  String? _errorMessage;

  AuthProvider(this._authService);

  // Getters
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  User? get currentUser => _authService.currentUser;
  bool get isAuthenticated => _authService.isAuthenticated;
  bool get isAdmin => _authService.isAdmin;
  bool get isStaff => _authService.isStaff;
  bool get isCustomer => _authService.isCustomer;

  /// Initialize auth provider
  Future<void> init() async {
    _isLoading = true;
    notifyListeners();
    await _authService.init();
    _isLoading = false;
    notifyListeners();
  }

  /// Register new user
  Future<bool> register({
    required String email,
    required String password,
    required String fullName,
    required String username,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final success = await _authService.register(
        email: email,
        password: password,
        fullName: fullName,
        username: username,
      );

      _isLoading = false;
      if (!success) {
        _errorMessage = 'Registration failed. Please try again.';
      }
      notifyListeners();
      return success;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'An error occurred during registration.';
      notifyListeners();
      return false;
    }
  }

  /// Login user
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final success = await _authService.login(
        email: email,
        password: password,
      );

      _isLoading = false;
      if (!success) {
        _errorMessage = 'Invalid email or password.';
      }
      notifyListeners();
      return success;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'An error occurred during login.';
      notifyListeners();
      return false;
    }
  }

  /// Logout user
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();
    await _authService.logout();
    _isLoading = false;
    _errorMessage = null;
    notifyListeners();
  }

  /// Clear error message
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
