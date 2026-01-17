/// STYLFLO Main Application
/// Entry point for the Flutter app with theme and provider setup
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:stylflo/core/navigation/app_router.dart';
import 'package:stylflo/core/theme/app_theme.dart';
import 'package:stylflo/features/auth/presentation/providers/auth_provider.dart';
import 'package:stylflo/firebase_options.dart';
import 'package:stylflo/shared/services/api_service.dart';
import 'package:stylflo/shared/services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize services
  final apiService = ApiService();
  final authService = AuthService(apiService);
  await authService.init();

  runApp(MyApp(
    authService: authService,
    apiService: apiService,
  ));
}

class MyApp extends StatelessWidget {
  final AuthService authService;
  final ApiService apiService;

  const MyApp({
    super.key,
    required this.authService,
    required this.apiService,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ApiService>.value(value: apiService),
        Provider<AuthService>.value(value: authService),
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => AuthProvider(authService),
        ),
      ],
      child: MaterialApp.router(
        title: 'STYLFLO',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: AppRouter.createRouter(authService),
      ),
    );
  }
}
