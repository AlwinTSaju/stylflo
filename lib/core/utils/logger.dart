/// Logger Utility
/// Provides logging functionality for debugging and monitoring
library;
import 'package:flutter/foundation.dart';

class AppLogger {
  // Simple logging implementation (logger package optional)
  static void _log(String level, String message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode) {
      print('[$level] $message');
      if (error != null) print('Error: $error');
      if (stackTrace != null) print('StackTrace: $stackTrace');
    }
  }

  /// Log debug message
  static void debug(String message, [dynamic error, StackTrace? stackTrace]) {
    _log('DEBUG', message, error, stackTrace);
  }

  /// Log info message
  static void info(String message) {
    _log('INFO', message);
  }

  /// Log warning message
  static void warning(String message, [dynamic error, StackTrace? stackTrace]) {
    _log('WARNING', message, error, stackTrace);
  }

  /// Log error message
  static void error(String message, [dynamic error, StackTrace? stackTrace]) {
    _log('ERROR', message, error, stackTrace);
  }

  /// Log error with API context
  static void apiError(String endpoint, dynamic error, [StackTrace? stackTrace]) {
    _log('API_ERROR', 'API Error [$endpoint]', error, stackTrace);
  }

  /// Log successful API call
  static void apiSuccess(String endpoint, dynamic response) {
    _log('API_SUCCESS', 'API Success [$endpoint]');
  }
}
