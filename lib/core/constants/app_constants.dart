/// App Constants
/// Global constants used throughout the application
class AppConstants {
  // App Info
  static const String appName = 'STYLFLO';
  static const String appVersion = '1.0.0';

  // API Base URL (Update with your backend URL)
  static const String baseUrl = 'http://localhost:5000/api';
  static const String apiVersion = '/v1';

  // Firebase Config
  static const String firebaseProjectId = 'stylflo-project';

  // Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userRoleKey = 'user_role';
  static const String userIdKey = 'user_id';
  static const String userPreferencesKey = 'user_preferences';
  static const String lastMoodKey = 'last_mood';

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration cacheExpiry = Duration(hours: 24);

  // Image Limits
  static const int maxImageSize = 5242880; // 5MB in bytes
  static const int maxImageWidth = 1080;
  static const int maxImageHeight = 1080;

  // Mood Detection
  static const List<String> moodCategories = [
    'Happy',
    'Sad',
    'Neutral',
    'Angry',
    'Excited',
    'Calm',
    'Confident',
  ];

  // Fabric Types
  static const List<String> fabricTypes = [
    'Cotton',
    'Linen',
    'Silk',
    'Wool',
    'Polyester',
    'Nylon',
    'Denim',
    'Leather',
    'Cashmere',
    'Blend',
  ];

  // Comfort Levels
  static const List<String> comfortLevels = [
    'Very Comfortable',
    'Comfortable',
    'Neutral',
    'Uncomfortable',
    'Very Uncomfortable',
  ];

  // User Roles
  static const String roleAdmin = 'admin';
  static const String roleStaff = 'staff';
  static const String roleCustomer = 'customer';

  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 300);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 500);
  static const Duration longAnimationDuration = Duration(milliseconds: 800);

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;
  static const int minNameLength = 2;
  static const int maxNameLength = 50;

  // Success/Error Messages
  static const String successMessage = 'Operation successful';
  static const String errorMessage = 'An error occurred. Please try again.';
  static const String networkError = 'Network error. Please check your connection.';
  static const String authError = 'Authentication failed. Please try again.';
  static const String permissionError = 'You do not have permission to perform this action.';
}

/// User Roles Enum
enum UserRole {
  admin('admin'),
  staff('staff'),
  customer('customer');

  final String value;
  const UserRole(this.value);

  static UserRole fromString(String value) {
    return UserRole.values.firstWhere(
      (role) => role.value == value.toLowerCase(),
      orElse: () => UserRole.customer,
    );
  }
}

/// Mood Types Enum
enum MoodType {
  happy('Happy'),
  sad('Sad'),
  neutral('Neutral'),
  angry('Angry'),
  excited('Excited'),
  calm('Calm'),
  confident('Confident');

  final String displayName;
  const MoodType(this.displayName);
}

/// Fabric Types Enum
enum FabricType {
  cotton('Cotton'),
  linen('Linen'),
  silk('Silk'),
  wool('Wool'),
  polyester('Polyester'),
  nylon('Nylon'),
  denim('Denim'),
  leather('Leather'),
  cashmere('Cashmere'),
  blend('Blend');

  final String displayName;
  const FabricType(this.displayName);
}

/// Comfort Level Enum
enum ComfortLevel {
  veryComfortable('Very Comfortable'),
  comfortable('Comfortable'),
  neutral('Neutral'),
  uncomfortable('Uncomfortable'),
  veryUncomfortable('Very Uncomfortable');

  final String displayName;
  const ComfortLevel(this.displayName);
}
