/// API Service
/// Centralized HTTP client for all API communication
library;
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../core/constants/app_constants.dart';
import '../../core/utils/logger.dart';
import '../models/auth_response_model.dart' as auth_model;
import '../models/clothing_item_model.dart' as clothing_model;
import '../models/mood_detection_model.dart' as mood_model;
import '../models/outfit_recommendation_model.dart' as outfit_model;
import '../models/user_model.dart' as user_model;

class ApiService {
  late final http.Client _client;
  String? _token;

  ApiService() {
    _client = http.Client();
  }

  void setToken(String token) {
    _token = token;
  }

  void clearToken() {
    _token = null;
  }

  // ============ HELPER METHODS ============

  Map<String, String> _getHeaders() {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  // ============ AUTH ENDPOINTS ============

  Future<auth_model.AuthResponse> register({
    required String email,
    required String password,
    required String fullName,
    required String username,
  }) async {
    try {
      AppLogger.debug('Registering user: $email');
      final response = await _client.post(
        Uri.parse('${AppConstants.baseUrl}/auth/register'),
        headers: _getHeaders(),
        body: jsonEncode({
          'email': email,
          'password': password,
          'fullName': fullName,
          'username': username,
        }),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        AppLogger.apiSuccess('/auth/register', response.body);
        return auth_model.AuthResponse.fromJson(jsonDecode(response.body));
      }
      throw Exception('Register failed: ${response.statusCode}');
    } catch (e) {
      AppLogger.error('Register failed', e);
      rethrow;
    }
  }

  Future<auth_model.AuthResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      AppLogger.debug('Logging in user: $email');
      final response = await _client.post(
        Uri.parse('${AppConstants.baseUrl}/auth/login'),
        headers: _getHeaders(),
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );
      if (response.statusCode == 200) {
        AppLogger.apiSuccess('/auth/login', response.body);
        return auth_model.AuthResponse.fromJson(jsonDecode(response.body));
      }
      throw Exception('Login failed: ${response.statusCode}');
    } catch (e) {
      AppLogger.error('Login failed', e);
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      AppLogger.debug('Logging out');
      await _client.post(
        Uri.parse('${AppConstants.baseUrl}/auth/logout'),
        headers: _getHeaders(),
      );
      clearToken();
    } catch (e) {
      clearToken();
    }
  }

  Future<auth_model.AuthResponse> verifyToken() async {
    try {
      AppLogger.debug('Verifying token');
      final response = await _client.post(
        Uri.parse('${AppConstants.baseUrl}/auth/verify-token'),
        headers: _getHeaders(),
      );
      if (response.statusCode == 200) {
        AppLogger.apiSuccess('/auth/verify-token', response.body);
        return auth_model.AuthResponse.fromJson(jsonDecode(response.body));
      }
      throw Exception('Verify token failed: ${response.statusCode}');
    } catch (e) {
      AppLogger.error('Verify token failed', e);
      rethrow;
    }
  }

  // ============ USER ENDPOINTS ============

  Future<user_model.User> getProfile() async {
    try {
      AppLogger.debug('Fetching user profile');
      final response = await _client.get(
        Uri.parse('${AppConstants.baseUrl}/users/profile'),
        headers: _getHeaders(),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        AppLogger.apiSuccess('/users/profile', response.body);
        return user_model.User.fromJson(data['data']);
      }
      throw Exception('Get profile failed: ${response.statusCode}');
    } catch (e) {
      AppLogger.error('Get profile failed', e);
      rethrow;
    }
  }

  Future<user_model.User> updateProfile({
    required String fullName,
    required String username,
    String? bio,
  }) async {
    try {
      AppLogger.debug('Updating profile');
      final response = await _client.put(
        Uri.parse('${AppConstants.baseUrl}/users/profile'),
        headers: _getHeaders(),
        body: jsonEncode({
          'fullName': fullName,
          'username': username,
          'bio': bio,
        }),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        AppLogger.apiSuccess('/users/profile', response.body);
        return user_model.User.fromJson(data['data']);
      }
      throw Exception('Update profile failed: ${response.statusCode}');
    } catch (e) {
      AppLogger.error('Update profile failed', e);
      rethrow;
    }
  }

  // ============ MOOD DETECTION ENDPOINTS ============

  Future<mood_model.MoodDetection> submitMoodDetection({
    required String moodType,
    required double confidence,
    String? selfieUrl,
  }) async {
    try {
      AppLogger.debug('Submitting mood detection: $moodType');
      final response = await _client.post(
        Uri.parse('${AppConstants.baseUrl}/mood/submit'),
        headers: _getHeaders(),
        body: jsonEncode({
          'moodType': moodType,
          'confidence': confidence,
          'selfieUrl': selfieUrl,
        }),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        AppLogger.apiSuccess('/mood/submit', response.body);
        return mood_model.MoodDetection.fromJson(data['data']);
      }
      throw Exception('Submit mood detection failed: ${response.statusCode}');
    } catch (e) {
      AppLogger.error('Submit mood detection failed', e);
      rethrow;
    }
  }

  Future<List<mood_model.MoodDetection>> getMoodHistory() async {
    try {
      AppLogger.debug('Getting mood history');
      final response = await _client.get(
        Uri.parse('${AppConstants.baseUrl}/mood/history'),
        headers: _getHeaders(),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        AppLogger.apiSuccess('/mood/history', response.body);
        final list = (data['data'] as List)
            .map((item) => mood_model.MoodDetection.fromJson(item))
            .toList();
        return list;
      }
      throw Exception('Get mood history failed: ${response.statusCode}');
    } catch (e) {
      AppLogger.error('Get mood history failed', e);
      rethrow;
    }
  }

  // ============ CLOTHING ENDPOINTS ============

  Future<clothing_model.ClothingItem> addClothingItem({
    required String name,
    required String category,
    required String fabricType,
    required String color,
  }) async {
    try {
      AppLogger.debug('Adding clothing item: $name');
      final response = await _client.post(
        Uri.parse('${AppConstants.baseUrl}/clothing/add'),
        headers: _getHeaders(),
        body: jsonEncode({
          'name': name,
          'category': category,
          'fabricType': fabricType,
          'color': color,
        }),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        AppLogger.apiSuccess('/clothing/add', response.body);
        return clothing_model.ClothingItem.fromJson(data['data']);
      }
      throw Exception('Add clothing item failed: ${response.statusCode}');
    } catch (e) {
      AppLogger.error('Add clothing item failed', e);
      rethrow;
    }
  }

  Future<List<clothing_model.ClothingItem>> getWardrobe() async {
    try {
      AppLogger.debug('Getting wardrobe');
      final response = await _client.get(
        Uri.parse('${AppConstants.baseUrl}/clothing/wardrobe'),
        headers: _getHeaders(),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        AppLogger.apiSuccess('/clothing/wardrobe', response.body);
        final list = (data['data'] as List)
            .map((item) => clothing_model.ClothingItem.fromJson(item))
            .toList();
        return list;
      }
      throw Exception('Get wardrobe failed: ${response.statusCode}');
    } catch (e) {
      AppLogger.error('Get wardrobe failed', e);
      rethrow;
    }
  }

  Future<void> deleteClothingItem(String itemId) async {
    try {
      AppLogger.debug('Deleting clothing item: $itemId');
      await _client.delete(
        Uri.parse('${AppConstants.baseUrl}/clothing/$itemId'),
        headers: _getHeaders(),
      );
    } catch (e) {
      AppLogger.error('Delete clothing item failed', e);
    }
  }

  // ============ RECOMMENDATION ENDPOINTS ============

  Future<List<outfit_model.OutfitRecommendation>> getRecommendations() async {
    try {
      AppLogger.debug('Getting recommendations');
      final response = await _client.get(
        Uri.parse('${AppConstants.baseUrl}/recommendations'),
        headers: _getHeaders(),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        AppLogger.apiSuccess('/recommendations', response.body);
        final list = (data['data'] as List)
            .map((item) => outfit_model.OutfitRecommendation.fromJson(item))
            .toList();
        return list;
      }
      throw Exception('Get recommendations failed: ${response.statusCode}');
    } catch (e) {
      AppLogger.error('Get recommendations failed', e);
      rethrow;
    }
  }

  Future<void> toggleFavoriteRecommendation(String recommendationId) async {
    try {
      AppLogger.debug('Toggling favorite: $recommendationId');
      await _client.post(
        Uri.parse('${AppConstants.baseUrl}/recommendations/$recommendationId/favorite'),
        headers: _getHeaders(),
      );
    } catch (e) {
      AppLogger.error('Toggle favorite failed', e);
      rethrow;
    }
  }

  // ============ ADMIN ENDPOINTS ============

  Future<List<user_model.User>> getAllUsers() async {
    try {
      AppLogger.debug('Getting all users');
      final response = await _client.get(
        Uri.parse('${AppConstants.baseUrl}/admin/users'),
        headers: _getHeaders(),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        AppLogger.apiSuccess('/admin/users', response.body);
        final list = (data['data'] as List)
            .map((item) => user_model.User.fromJson(item))
            .toList();
        return list;
      }
      throw Exception('Get all users failed: ${response.statusCode}');
    } catch (e) {
      AppLogger.error('Get all users failed', e);
      rethrow;
    }
  }

  Future<Map<String, dynamic>> getSystemStats() async {
    try {
      AppLogger.debug('Getting system stats');
      final response = await _client.get(
        Uri.parse('${AppConstants.baseUrl}/admin/stats'),
        headers: _getHeaders(),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        AppLogger.apiSuccess('/admin/stats', response.body);
        return data['data'];
      }
      throw Exception('Get system stats failed: ${response.statusCode}');
    } catch (e) {
      AppLogger.error('Get system stats failed', e);
      rethrow;
    }
  }
}
