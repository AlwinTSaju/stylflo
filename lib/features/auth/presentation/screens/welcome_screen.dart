/// Welcome Screen
/// First screen showing app branding and options to login/register
library;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stylflo/core/theme/app_colors.dart';
import 'package:stylflo/core/constants/app_constants.dart';
import 'package:stylflo/shared/widgets/custom_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Stack(
        children: [
          // Gradient background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primary,
                  AppColors.primaryDark,
                ],
              ),
            ),
          ),
          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo/App Name
                  Column(
                    children: [
                      const Icon(
                        Icons.checkroom_rounded,
                        size: 80,
                        color: Colors.white,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        AppConstants.appName,
                        style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'AI-Powered Outfit Recommendations',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.white70,
                            ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  const SizedBox(height: 64),
                  // Features
                  Column(
                    children: const [
                      _FeatureItem(
                        icon: Icons.face_6,
                        title: 'Mood Detection',
                        description: 'Capture selfies for mood analysis',
                      ),
                      SizedBox(height: 24),
                      _FeatureItem(
                        icon: Icons.image,
                        title: 'Fabric Recognition',
                        description: 'Scan clothing for material details',
                      ),
                      SizedBox(height: 24),
                      _FeatureItem(
                        icon: Icons.style_rounded,
                        title: 'Smart Recommendations',
                        description: 'Get personalized outfit suggestions',
                      ),
                    ],
                  ),
                  const SizedBox(height: 64),
                  // Buttons
                  Column(
                    children: [
                      PrimaryButton(
                        label: 'Get Started',
                        onPressed: () => context.go('/register'),
                      ),
                      const SizedBox(height: 16),
                      SecondaryButton(
                        label: 'Sign In',
                        onPressed: () => context.go('/login'),
                        textColor: Colors.white,
                        borderColor: Colors.white,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white24,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.white70,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
