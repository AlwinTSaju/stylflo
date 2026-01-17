/// Authentication Service
/// Handles authentication state and logic
library;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stylflo/core/constants/app_constants.dart';
import 'package:stylflo/core/utils/logger.dart';
import 'package:stylflo/shared/models/user_model.dart';
import 'package:stylflo/shared/services/api_service.dart';

class AuthService {
  final ApiService _apiService;
  late SharedPreferences _prefs;

  User? _currentUser;
  String? _token;

  bool _isInitialized = false;

  AuthService(this._apiService);

  /// Initialize auth service
  Future<void> init() async {
    if (_isInitialized) return;

    _prefs = await SharedPreferences.getInstance();
    _token = _prefs.getString(AppConstants.authTokenKey);
    final userId = _prefs.getString(AppConstants.userIdKey);

    if (_token != null && userId != null) {
      _apiService.setToken(_token!);
      final isValid = await _apiService.verifyToken();
      if (isValid.success) {
        await _loadUserProfile();
      } else {
        await logout();
      }
    }

    _isInitialized = true;
    AppLogger.info('AuthService initialized');
  }

  /// Register new user
  Future<bool> register({
    required String email,
    required String password,
    required String fullName,
    required String username,
  }) async {
    try {
      final response = await _apiService.register(
        email: email,
        password: password,
        fullName: fullName,
        username: username,
      );

      if (response.success && response.token != null && response.user != null) {
        _token = response.token;
        _currentUser = response.user;
        await _saveAuthData();
        _apiService.setToken(_token!);
        AppLogger.info('User registered: ${response.user!.email}');
        return true;
      }
      AppLogger.warning('Registration failed: ${response.message}');
      return false;
    } catch (e) {
      AppLogger.error('Register error', e);
      return false;
    }
  }

  /// Login user
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiService.login(
        email: email,
        password: password,
      );

      if (response.success && response.token != null && response.user != null) {
        _token = response.token;
        _currentUser = response.user;
        await _saveAuthData();
        _apiService.setToken(_token!);
        AppLogger.info('User logged in: ${response.user!.email}');
        return true;
      }
      AppLogger.warning('Login failed: ${response.message}');
      return false;
    } catch (e) {
      AppLogger.error('Login error', e);
      return false;
    }
  }

  /// Logout user
  Future<void> logout() async {
    try {
      await _apiService.logout();
      _token = null;
      _currentUser = null;
      _apiService.clearToken();
      await _prefs.clear();
      AppLogger.info('User logged out');
    } catch (e) {
      AppLogger.error('Logout error', e);
      _token = null;
      _currentUser = null;
    }
  }

  /// Load user profile
  Future<void> _loadUserProfile() async {
    try {
      final user = await _apiService.getProfile();
      _currentUser = user;
        } catch (e) {
      AppLogger.error('Load user profile error', e);
    }
  }

  /// Save authentication data to local storage
  Future<void> _saveAuthData() async {
    if (_token != null && _currentUser != null) {
      await _prefs.setString(AppConstants.authTokenKey, _token!);
      await _prefs.setString(AppConstants.userIdKey, _currentUser!.id);
      await _prefs.setString(AppConstants.userRoleKey, _currentUser!.role.value);
    }
  }

  // Getters
  User? get currentUser => _currentUser;
  String? get token => _token;
  bool get isAuthenticated => _token != null && _currentUser != null;
  bool get isAdmin => _currentUser?.role == UserRole.admin;
  bool get isStaff => _currentUser?.role == UserRole.staff;
  bool get isCustomer => _currentUser?.role == UserRole.customer;
}
