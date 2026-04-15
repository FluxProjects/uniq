import 'package:flutter/material.dart';

class StyleRecommendation {
  final String name;
  final String description;
  final String imagePrompt;

  StyleRecommendation({
    required this.name,
    required this.description,
    required this.imagePrompt,
  });

  factory StyleRecommendation.fromJson(Map<String, dynamic> json) {
    return StyleRecommendation(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      imagePrompt: json['image_prompt'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'image_prompt': imagePrompt,
    };
  }
}

class HairAttribute {
  final String id;
  final String name;
  final IconData icon;

  HairAttribute({required this.id, required this.name, required this.icon});
}
