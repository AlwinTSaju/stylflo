/// Mood Detection Model
/// Represents emotion/mood detection from selfie
library;
import 'package:stylflo/core/constants/app_constants.dart';

class MoodDetection {
  final String id;
  final String userId;
  final String selfieImageUrl;
  final MoodType detectedMood;
  final Map<String, double> moodConfidence; // e.g., {"happy": 0.85, "calm": 0.10}
  final DateTime timestamp;
  final String? additionalNotes;

  const MoodDetection({
    required this.id,
    required this.userId,
    required this.selfieImageUrl,
    required this.detectedMood,
    required this.moodConfidence,
    required this.timestamp,
    this.additionalNotes,
  });

  /// Create from JSON
  factory MoodDetection.fromJson(Map<String, dynamic> json) {
    return MoodDetection(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      selfieImageUrl: json['selfie_image_url'] ?? '',
      detectedMood: MoodType.values.firstWhere(
        (mood) => mood.displayName == (json['detected_mood'] ?? 'Neutral'),
        orElse: () => MoodType.neutral,
      ),
      moodConfidence: Map<String, double>.from(
        (json['mood_confidence'] as Map?)?.map((k, v) => MapEntry(k, (v as num).toDouble())) ?? {},
      ),
      timestamp: DateTime.tryParse(json['timestamp'] ?? '') ?? DateTime.now(),
      additionalNotes: json['additional_notes'],
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'selfie_image_url': selfieImageUrl,
      'detected_mood': detectedMood.displayName,
      'mood_confidence': moodConfidence,
      'timestamp': timestamp.toIso8601String(),
      'additional_notes': additionalNotes,
    };
  }

  /// Get primary mood confidence percentage
  double getPrimaryMoodConfidence() {
    return (moodConfidence[detectedMood.displayName] ?? 0) * 100;
  }

  @override
  String toString() {
    return 'MoodDetection(id: $id, detectedMood: ${detectedMood.displayName}, confidence: ${getPrimaryMoodConfidence().toStringAsFixed(1)}%)';
  }
}
