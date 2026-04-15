import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import '../../../backend/utils/custom_snackbar.dart';

class StyleRecommenderController extends GetxController {
  final box = GetStorage();
  final String storageKey = 'styleRecommendationHistory';

  var selectedLength = Rxn<String>();
  var selectedTexture = Rxn<String>();
  var selectedShape = Rxn<String>();
  var isGenerating = false.obs;
  var recommendations = <StyleRecommendation>[].obs;
  var history = <StyleRecommendationResult>[].obs;
  var viewingHistory = false.obs;

  final List<HairAttribute> hairLengths = [
    HairAttribute(id: 'short', name: 'Short', icon: Icons.content_cut),
    HairAttribute(id: 'medium', name: 'Medium', icon: Icons.straighten),
    HairAttribute(id: 'long', name: 'Long', icon: Icons.flare),
  ];

  final List<HairAttribute> hairTextures = [
    HairAttribute(
      id: 'straight',
      name: 'Straight',
      icon: Icons.horizontal_rule,
    ),
    HairAttribute(id: 'wavy', name: 'Wavy', icon: Icons.waves),
    HairAttribute(id: 'curly', name: 'Curly', icon: Icons.texture),
    HairAttribute(id: 'coily', name: 'Coily', icon: Icons.blur_circular),
  ];

  final List<HairAttribute> faceShapes = [
    HairAttribute(id: 'oval', name: 'Oval', icon: Icons.panorama_fish_eye),
    HairAttribute(
      id: 'round',
      name: 'Round',
      icon: Icons.radio_button_unchecked,
    ),
    HairAttribute(id: 'square', name: 'Square', icon: Icons.crop_square),
    HairAttribute(id: 'heart', name: 'Heart', icon: Icons.favorite),
    HairAttribute(id: 'diamond', name: 'Diamond', icon: Icons.change_history),
  ];

  @override
  void onInit() {
    super.onInit();
    loadHistory();
  }

  Future<void> generateStyles() async {
    if (selectedLength.value == null ||
        selectedTexture.value == null ||
        selectedShape.value == null) {
      CustomSnackBar.error('Select length, texture & face shape');
      return;
    }

    isGenerating.value = true;

    try {
      final response = await http.post(
        Uri.parse('https://api.a0.dev/ai/llm'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'messages': [
            {
              'role': 'system',
              'content':
                  'You are an expert hairstylist AI. Given JSON { length, texture, faceShape }, return ONLY a JSON array of 5 hairstyle recommendations. Each item must have keys: name (string), description (string, max 25 words), image_prompt (string describing the hairstyle for image generation). No additional text.',
            },
            {
              'role': 'user',
              'content': jsonEncode({
                'length': selectedLength.value,
                'texture': selectedTexture.value,
                'faceShape': selectedShape.value,
              }),
            },
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String raw = data['completion'];

        final regex = RegExp(r'\[[\s\S]*\]');
        final match = regex.firstMatch(raw);
        if (match != null) {
          raw = match.group(0)!;
        }

        try {
          final List<dynamic> parsed = jsonDecode(raw);
          recommendations.assignAll(
            parsed.map((r) => StyleRecommendation.fromJson(r)).toList(),
          );
          CustomSnackBar.success('Styles ready!');
        } catch (e) {
          // Fallback with sample data
          recommendations.assignAll(_getSampleRecommendations());
          CustomSnackBar.info('AI unavailable – using sample styles');
        }
      } else {
        throw Exception('API Error: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Style generation error: $e');
      recommendations.assignAll(_getSampleRecommendations());
      CustomSnackBar.info('Using sample styles');
    } finally {
      isGenerating.value = false;
    }
  }

  List<StyleRecommendation> _getSampleRecommendations() {
    return [
      StyleRecommendation(
        name: 'Soft Layered Bob',
        description:
            'Chin-length bob with subtle layers adding movement and volume.',
        imagePrompt: 'soft layered bob hairstyle chestnut hair studio portrait',
      ),
      StyleRecommendation(
        name: 'Beachy Waves',
        description:
            'Loose medium waves offering effortless, sun-kissed texture.',
        imagePrompt: 'medium length beachy waves hairstyle natural light',
      ),
      StyleRecommendation(
        name: 'Curtain Bangs',
        description:
            'Face-framing fringe blending seamlessly into shoulder-length layers.',
        imagePrompt: 'curtain bangs shoulder length hairstyle salon',
      ),
      StyleRecommendation(
        name: 'Textured Pixie',
        description:
            'Short pixie cut with tousled texture for a chic modern look.',
        imagePrompt: 'textured pixie cut brunette high fashion',
      ),
      StyleRecommendation(
        name: 'Long Layers with Face Framing',
        description:
            'Long layered cut with soft face-framing strands enhancing shape.',
        imagePrompt: 'long layers face framing hairstyle glossy hair closeup',
      ),
    ];
  }

  Future<void> saveRecommendations() async {
    if (recommendations.isEmpty) return;

    try {
      final resultToSave = StyleRecommendationResult(
        length: selectedLength.value!,
        texture: selectedTexture.value!,
        faceShape: selectedShape.value!,
        recommendations: recommendations.toList(),
        date: DateTime.now().toIso8601String(),
      );

      List<StyleRecommendationResult> currentHistory = List.from(history);
      currentHistory.insert(0, resultToSave);
      if (currentHistory.length > 10) {
        currentHistory = currentHistory.sublist(0, 10);
      }

      history.assignAll(currentHistory);

      final List<Map<String, dynamic>> jsonList = currentHistory
          .map((r) => r.toJson())
          .toList();
      await box.write(storageKey, jsonEncode(jsonList));

      CustomSnackBar.success('Styles saved to history');
    } catch (e) {
      debugPrint('Save Error: $e');
      CustomSnackBar.error('Failed to save styles');
    }
  }

  void loadHistory() {
    final stored = box.read(storageKey);
    if (stored != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(stored);
        history.assignAll(
          jsonList.map((j) => StyleRecommendationResult.fromJson(j)).toList(),
        );
      } catch (e) {
        debugPrint('Load Error: $e');
      }
    }
  }

  void clearHistory() {
    box.remove(storageKey);
    history.clear();
    Get.back();
  }

  void deleteRecommendation(int index) {
    history.removeAt(index);
    final List<Map<String, dynamic>> jsonList = history
        .map((r) => r.toJson())
        .toList();
    box.write(storageKey, jsonEncode(jsonList));
  }

  void reset() {
    recommendations.clear();
    selectedLength.value = null;
    selectedTexture.value = null;
    selectedShape.value = null;
  }
}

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
      imagePrompt: json['image_prompt'] ?? json['imagePrompt'] ?? '',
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

class StyleRecommendationResult {
  final String length;
  final String texture;
  final String faceShape;
  final List<StyleRecommendation> recommendations;
  final String? date;

  StyleRecommendationResult({
    required this.length,
    required this.texture,
    required this.faceShape,
    required this.recommendations,
    this.date,
  });

  factory StyleRecommendationResult.fromJson(Map<String, dynamic> json) {
    return StyleRecommendationResult(
      length: json['length'] ?? '',
      texture: json['texture'] ?? '',
      faceShape: json['faceShape'] ?? '',
      recommendations:
          (json['recommendations'] as List?)
              ?.map((r) => StyleRecommendation.fromJson(r))
              .toList() ??
          [],
      date: json['date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'length': length,
      'texture': texture,
      'faceShape': faceShape,
      'recommendations': recommendations.map((r) => r.toJson()).toList(),
      'date': date,
    };
  }
}

class HairAttribute {
  final String id;
  final String name;
  final IconData icon;

  HairAttribute({required this.id, required this.name, required this.icon});
}
