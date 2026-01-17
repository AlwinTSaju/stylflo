/// Auth Response Model
/// Represents authentication response from backend
library;
import 'user_model.dart';

class AuthResponse {
  final bool success;
  final String message;
  final String? token;
  final User? user;
  final int statusCode;

  const AuthResponse({
    required this.success,
    required this.message,
    this.token,
    this.user,
    required this.statusCode,
  });

  /// Create from JSON
  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? 'Unknown error',
      token: json['token'],
      user: json['user'] != null ? User.fromJson(json['user']) : null,
      statusCode: json['status_code'] ?? 500,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'token': token,
      'user': user?.toJson(),
      'status_code': statusCode,
    };
  }

  @override
  String toString() {
    return 'AuthResponse(success: $success, message: $message, user: $user)';
  }
}
