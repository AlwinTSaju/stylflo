/// User Model
/// Represents a user in the system with role-based attributes
library;
import 'package:stylflo/core/constants/app_constants.dart';

class User {
  final String id;
  final String email;
  final String fullName;
  final String username;
  final UserRole role;
  final String? profileImageUrl;
  final String? bio;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final bool isActive;

  const User({
    required this.id,
    required this.email,
    required this.fullName,
    required this.username,
    required this.role,
    this.profileImageUrl,
    this.bio,
    required this.createdAt,
    this.updatedAt,
    this.isActive = true,
  });

  /// Create User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      email: json['email'] ?? '',
      fullName: json['full_name'] ?? '',
      username: json['username'] ?? '',
      role: UserRole.fromString(json['role'] ?? 'customer'),
      profileImageUrl: json['profile_image_url'],
      bio: json['bio'],
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
      isActive: json['is_active'] ?? true,
    );
  }

  /// Convert User to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'full_name': fullName,
      'username': username,
      'role': role.value,
      'profile_image_url': profileImageUrl,
      'bio': bio,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'is_active': isActive,
    };
  }

  /// Copy with new values
  User copyWith({
    String? id,
    String? email,
    String? fullName,
    String? username,
    UserRole? role,
    String? profileImageUrl,
    String? bio,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      username: username ?? this.username,
      role: role ?? this.role,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      bio: bio ?? this.bio,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, email: $email, fullName: $fullName, role: ${role.value})';
  }
}
