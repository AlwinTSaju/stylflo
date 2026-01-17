/// App Router Configuration
/// Handles navigation and route management with role-based access
library;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stylflo/features/admin/presentation/screens/admin_dashboard_screen.dart';
import 'package:stylflo/features/auth/presentation/screens/login_screen.dart';
import 'package:stylflo/features/auth/presentation/screens/register_screen.dart';
import 'package:stylflo/features/auth/presentation/screens/welcome_screen.dart';
import 'package:stylflo/features/customer/presentation/screens/customer_home_screen.dart';
import 'package:stylflo/features/customer/presentation/screens/mood_detection_screen.dart';
import 'package:stylflo/features/customer/presentation/screens/wardrobe_screen.dart';
import 'package:stylflo/features/staff/presentation/screens/staff_dashboard_screen.dart';
import 'package:stylflo/shared/services/auth_service.dart';

class AppRouter {
  static final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

  static GoRouter createRouter(AuthService authService) {
    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      initialLocation: '/',
      redirect: (context, state) async {
        final isAuthenticated = authService.isAuthenticated;
        final isLoggingIn = state.matchedLocation == '/login';
        final isRegistering = state.matchedLocation == '/register';
        final isWelcome = state.matchedLocation == '/';

        // Redirect to welcome if not authenticated
        if (!isAuthenticated) {
          if (isLoggingIn || isRegistering || isWelcome) {
            return null; // Allow access to auth screens
          }
          return '/';
        }

        // Redirect authenticated users away from auth screens
        if (isLoggingIn || isRegistering || isWelcome) {
          if (authService.isAdmin) {
            return '/admin';
          } else if (authService.isStaff) {
            return '/staff';
          } else {
            return '/customer';
          }
        }

        // Role-based access control
        final location = state.matchedLocation;
        if (location.startsWith('/admin') && !authService.isAdmin) {
          return '/customer';
        }
        if (location.startsWith('/staff') && !authService.isStaff) {
          return '/customer';
        }

        return null;
      },
      routes: [
        // Auth Routes
        GoRoute(
          path: '/',
          name: 'welcome',
          builder: (context, state) => const WelcomeScreen(),
          routes: [
            GoRoute(
              path: 'login',
              name: 'login',
              builder: (context, state) => const LoginScreen(),
            ),
            GoRoute(
              path: 'register',
              name: 'register',
              builder: (context, state) => const RegisterScreen(),
            ),
          ],
        ),

        // Customer Routes
        GoRoute(
          path: '/customer',
          name: 'customer',
          builder: (context, state) => const CustomerHomeScreen(),
          routes: [
            GoRoute(
              path: 'mood-detection',
              name: 'mood-detection',
              builder: (context, state) => const MoodDetectionScreen(),
            ),
            GoRoute(
              path: 'wardrobe',
              name: 'wardrobe',
              builder: (context, state) => const WardrobeScreen(),
            ),
            // TODO: Add more customer routes
            // - Recommendations detail
            // - History
            // - Profile
          ],
        ),

        // Admin Routes
        GoRoute(
          path: '/admin',
          name: 'admin',
          builder: (context, state) => const AdminDashboardScreen(),
          routes: [
            // TODO: Add admin routes
            // - User Management
            // - Fashion Rules
            // - Fabric Categories
            // - System Logs
          ],
        ),

        // Staff Routes
        GoRoute(
          path: '/staff',
          name: 'staff',
          builder: (context, state) => const StaffDashboardScreen(),
          routes: [
            // TODO: Add staff routes
            // - Trend Management
            // - Outfit Management
            // - Fabric Classification
            // - Feedback Review
          ],
        ),
      ],
      // Error builder
      errorBuilder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Error'),
          ),
          body: Center(
            child: Text('Page not found: ${state.matchedLocation}'),
          ),
        );
      },
    );
  }
}
