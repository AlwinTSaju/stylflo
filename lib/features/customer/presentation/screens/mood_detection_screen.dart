/// Mood Detection Screen
/// Capture selfie and analyze emotional state
library;
import 'package:flutter/material.dart';
import 'package:stylflo/core/theme/app_colors.dart';
import 'package:stylflo/shared/widgets/custom_button.dart';

class MoodDetectionScreen extends StatefulWidget {
  const MoodDetectionScreen({super.key});

  @override
  State<MoodDetectionScreen> createState() => _MoodDetectionScreenState();
}

class _MoodDetectionScreenState extends State<MoodDetectionScreen> {
  bool _isLoading = false;
  String? _detectedMood;
  double _confidence = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detect Your Mood'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Capture Your Mood',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Take a selfie so we can detect your current emotional state and provide the perfect outfit recommendation',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            const SizedBox(height: 32),
            // Camera Preview Area
            Container(
              height: 300,
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.mediumGrey,
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.camera_alt_rounded,
                    size: 64,
                    color: AppColors.primary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Camera Preview',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Capture Button
            PrimaryButton(
              label: 'Take Selfie',
              isLoading: _isLoading,
              onPressed: _captureSelfie,
            ),
            const SizedBox(height: 24),
            // Or Upload
            Row(
              children: [
                Expanded(child: Container(height: 1, color: AppColors.mediumGrey)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    'Or',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                Expanded(child: Container(height: 1, color: AppColors.mediumGrey)),
              ],
            ),
            const SizedBox(height: 24),
            SecondaryButton(
              label: 'Upload from Gallery',
              onPressed: _uploadFromGallery,
            ),
            // Result Display
            if (_detectedMood != null) ...[
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.secondaryLight,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.secondary),
                ),
                child: Column(
                  children: [
                    Text(
                      'Detected Mood',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      _detectedMood!,
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            color: AppColors.secondary,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Confidence: ${(_confidence * 100).toStringAsFixed(1)}%',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Get Recommendations',
                onPressed: () {
                  // Navigate to recommendations
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _captureSelfie() async {
    setState(() => _isLoading = true);
    // TODO: Implement camera capture
    await Future.delayed(const Duration(seconds: 2));
    setState(() {
      _isLoading = false;
      _detectedMood = 'Happy';
      _confidence = 0.85;
    });
  }

  Future<void> _uploadFromGallery() async {
    // TODO: Implement gallery picker
  }
}
