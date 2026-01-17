/// Clothing Item Model
/// Represents a single piece of clothing in the user's wardrobe
library;
import 'package:stylflo/core/constants/app_constants.dart';

class ClothingItem {
  final String id;
  final String userId;
  final String name;
  final String description;
  final String category; // e.g., "Top", "Bottom", "Dress"
  final FabricType fabricType;
  final String color;
  final String imageUrl;
  final ComfortLevel comfortLevel;
  final List<String> tags;
  final DateTime dateAdded;
  final bool isFavorite;

  const ClothingItem({
    required this.id,
    required this.userId,
    required this.name,
    required this.description,
    required this.category,
    required this.fabricType,
    required this.color,
    required this.imageUrl,
    required this.comfortLevel,
    required this.tags,
    required this.dateAdded,
    this.isFavorite = false,
  });

  /// Create from JSON
  factory ClothingItem.fromJson(Map<String, dynamic> json) {
    return ClothingItem(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      fabricType: FabricType.values.firstWhere(
        (fabric) => fabric.displayName == (json['fabric_type'] ?? 'Cotton'),
        orElse: () => FabricType.cotton,
      ),
      color: json['color'] ?? '',
      imageUrl: json['image_url'] ?? '',
      comfortLevel: ComfortLevel.values.firstWhere(
        (comfort) => comfort.displayName == (json['comfort_level'] ?? 'Comfortable'),
        orElse: () => ComfortLevel.comfortable,
      ),
      tags: List<String>.from(json['tags'] ?? []),
      dateAdded: DateTime.tryParse(json['date_added'] ?? '') ?? DateTime.now(),
      isFavorite: json['is_favorite'] ?? false,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'description': description,
      'category': category,
      'fabric_type': fabricType.displayName,
      'color': color,
      'image_url': imageUrl,
      'comfort_level': comfortLevel.displayName,
      'tags': tags,
      'date_added': dateAdded.toIso8601String(),
      'is_favorite': isFavorite,
    };
  }

  /// Copy with new values
  ClothingItem copyWith({
    String? id,
    String? userId,
    String? name,
    String? description,
    String? category,
    FabricType? fabricType,
    String? color,
    String? imageUrl,
    ComfortLevel? comfortLevel,
    List<String>? tags,
    DateTime? dateAdded,
    bool? isFavorite,
  }) {
    return ClothingItem(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      description: description ?? this.description,
      category: category ?? this.category,
      fabricType: fabricType ?? this.fabricType,
      color: color ?? this.color,
      imageUrl: imageUrl ?? this.imageUrl,
      comfortLevel: comfortLevel ?? this.comfortLevel,
      tags: tags ?? this.tags,
      dateAdded: dateAdded ?? this.dateAdded,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  String toString() {
    return 'ClothingItem(id: $id, name: $name, category: $category, fabric: ${fabricType.displayName})';
  }
}
