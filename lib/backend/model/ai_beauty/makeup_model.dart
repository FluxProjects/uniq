import 'package:flutter/material.dart';

class MakeupLook {
  final String imagePrompt;
  final List<MakeupColor> colorPalette;
  final List<String> stepByStep;
  final List<ProductRecommendation> productRecommendations;

  MakeupLook({
    required this.imagePrompt,
    required this.colorPalette,
    required this.stepByStep,
    required this.productRecommendations,
  });

  factory MakeupLook.fromJson(Map<String, dynamic> json) {
    return MakeupLook(
      imagePrompt: json['image_prompt'] ?? '',
      colorPalette: (json['colorPalette'] as List)
          .map((i) => MakeupColor.fromJson(i))
          .toList(),
      stepByStep: List<String>.from(json['stepByStep'] ?? []),
      productRecommendations: (json['productRecommendations'] as List)
          .map((i) => ProductRecommendation.fromJson(i))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'image_prompt': imagePrompt,
      'colorPalette': colorPalette.map((i) => i.toJson()).toList(),
      'stepByStep': stepByStep,
      'productRecommendations': productRecommendations
          .map((i) => i.toJson())
          .toList(),
    };
  }
}

class MakeupColor {
  final String name;
  final String hex;

  MakeupColor({required this.name, required this.hex});

  factory MakeupColor.fromJson(Map<String, dynamic> json) {
    return MakeupColor(name: json['name'] ?? '', hex: json['hex'] ?? '#000000');
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'hex': hex};
  }

  Color get color => Color(int.parse(hex.replaceFirst('#', '0xFF')));
}

class ProductRecommendation {
  final String brand;
  final String product;
  final String shade;

  ProductRecommendation({
    required this.brand,
    required this.product,
    required this.shade,
  });

  factory ProductRecommendation.fromJson(Map<String, dynamic> json) {
    return ProductRecommendation(
      brand: json['brand'] ?? '',
      product: json['product'] ?? '',
      shade: json['shade'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'brand': brand, 'product': product, 'shade': shade};
  }
}
