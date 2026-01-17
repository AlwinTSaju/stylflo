/// Outfit Recommendation Model
/// Represents a personalized outfit recommendation
library;
import 'package:stylflo/core/constants/app_constants.dart';

class OutfitRecommendation {
  final String id;
  final String userId;
  final String title;
  final String description;
  final MoodType mood;
  final List<String> clothingItems; // IDs of clothing items
  final List<FabricType> dominantFabrics;
  final String imageUrl;
  final double confidenceScore; // 0-100
  final DateTime createdAt;
  final int viewCount;
  final bool isFavorite;

  const OutfitRecommendation({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.mood,
    required this.clothingItems,
    required this.dominantFabrics,
    required this.imageUrl,
    required this.confidenceScore,
    required this.createdAt,
    this.viewCount = 0,
    this.isFavorite = false,
  });

  /// Create from JSON
  factory OutfitRecommendation.fromJson(Map<String, dynamic> json) {
    return OutfitRecommendation(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      mood: MoodType.values.firstWhere(
        (mood) => mood.displayName == (json['mood'] ?? 'Neutral'),
        orElse: () => MoodType.neutral,
      ),
      clothingItems: List<String>.from(json['clothing_items'] ?? []),
      dominantFabrics: (json['dominant_fabrics'] as List?)?.map((fabric) {
            return FabricType.values.firstWhere(
              (f) => f.displayName == fabric,
              orElse: () => FabricType.cotton,
            );
          }).toList() ??
          [],
      imageUrl: json['image_url'] ?? '',
      confidenceScore: (json['confidence_score'] ?? 0).toDouble(),
      createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      viewCount: json['view_count'] ?? 0,
      isFavorite: json['is_favorite'] ?? false,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'title': title,
      'description': description,
      'mood': mood.displayName,
      'clothing_items': clothingItems,
      'dominant_fabrics': dominantFabrics.map((f) => f.displayName).toList(),
      'image_url': imageUrl,
      'confidence_score': confidenceScore,
      'created_at': createdAt.toIso8601String(),
      'view_count': viewCount,
      'is_favorite': isFavorite,
    };
  }

  /// Copy with new values
  OutfitRecommendation copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    MoodType? mood,
    List<String>? clothingItems,
    List<FabricType>? dominantFabrics,
    String? imageUrl,
    double? confidenceScore,
    DateTime? createdAt,
    int? viewCount,
    bool? isFavorite,
  }) {
    return OutfitRecommendation(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      mood: mood ?? this.mood,
      clothingItems: clothingItems ?? this.clothingItems,
      dominantFabrics: dominantFabrics ?? this.dominantFabrics,
      imageUrl: imageUrl ?? this.imageUrl,
      confidenceScore: confidenceScore ?? this.confidenceScore,
      createdAt: createdAt ?? this.createdAt,
      viewCount: viewCount ?? this.viewCount,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  String toString() {
    return 'OutfitRecommendation(id: $id, title: $title, mood: ${mood.displayName})';
  }
}
