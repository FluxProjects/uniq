import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import '../../../backend/model/ai_beauty/nail_art_model.dart';
import '../../../backend/utils/custom_snackbar.dart';

class NailArtGeneratorController extends GetxController {
  final box = GetStorage();
  final String storageKey = 'nailArtHistory';
  final TextEditingController paletteController = TextEditingController();

  /* ---------- Static option data ---------- */
  final occasions = [
    {'id': 'everyday', 'name': 'Everyday', 'icon': Icons.event},
    {'id': 'wedding', 'name': 'Wedding', 'icon': Icons.favorite},
    {'id': 'party', 'name': 'Party', 'icon': Icons.celebration},
    {'id': 'holiday', 'name': 'Holiday', 'icon': Icons.beach_access},
  ];

  final shapes = [
    {'id': 'square', 'name': 'Square', 'icon': Icons.crop_square},
    {'id': 'oval', 'name': 'Oval', 'icon': Icons.panorama_fish_eye},
    {'id': 'almond', 'name': 'Almond', 'icon': Icons.change_history},
    {'id': 'stiletto', 'name': 'Stiletto', 'icon': Icons.navigation},
  ];

  final skillLevels = [
    {'id': 'beginner', 'name': 'Beginner', 'icon': Icons.thumb_up},
    {'id': 'intermediate', 'name': 'Intermediate', 'icon': Icons.build},
    {'id': 'pro', 'name': 'Pro', 'icon': Icons.bolt},
  ];

  /* ---------- State ---------- */
  var selectedOccasion = ''.obs;
  var selectedShape = ''.obs;
  var selectedSkill = ''.obs;
  var isGenerating = false.obs;
  var designs = <NailArtDesign>[].obs;
  var history = <NailArtResult>[].obs;
  var viewingHistory = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadHistory();
  }

  void generateDesigns() async {
    if (selectedOccasion.isEmpty ||
        selectedShape.isEmpty ||
        selectedSkill.isEmpty) {
      CustomSnackBar.error('Please select occasion, shape & skill level');
      return;
    }
    final palette = paletteController.text.trim();
    if (palette.isEmpty) {
      CustomSnackBar.error('Enter a colour palette');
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
                  'You are a professional nail artist AI. Generate 3 unique nail art designs JSON based on parameters. Output JSON with a key "designs" which is an array of objects with keys: title, description, image_prompt. Return ONLY valid JSON.',
            },
            {
              'role': 'user',
              'content': jsonEncode({
                'occasion': selectedOccasion.value,
                'shape': selectedShape.value,
                'skillLevel': selectedSkill.value,
                'colorPalette': palette,
              }),
            },
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String raw = data['completion'];
        final regex = RegExp(r'\{[\s\S]*\}');
        final match = regex.firstMatch(raw);
        if (match != null) {
          raw = match.group(0)!;
        }

        final parsed = jsonDecode(raw);
        final List list = parsed['designs'] ?? [];
        designs.assignAll(list.map((i) => NailArtDesign.fromJson(i)).toList());
        CustomSnackBar.success('Designs ready!');
      } else {
        CustomSnackBar.error('Server error: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('API Error: $e');
      CustomSnackBar.error('Failed to generate designs');
    } finally {
      isGenerating.value = false;
    }
  }

  void reset() {
    designs.clear();
    selectedOccasion.value = '';
    selectedShape.value = '';
    selectedSkill.value = '';
    paletteController.clear();
  }

  Future<void> saveDesigns() async {
    if (designs.isEmpty) return;

    try {
      final designsToSave = NailArtResult(
        occasion: selectedOccasion.value,
        shape: selectedShape.value,
        skillLevel: selectedSkill.value,
        colorPalette: paletteController.text.trim(),
        designs: designs.toList(),
        date: DateTime.now().toIso8601String(),
      );

      List<NailArtResult> currentHistory = List.from(history);
      currentHistory.insert(0, designsToSave);
      if (currentHistory.length > 10) {
        currentHistory = currentHistory.sublist(0, 10);
      }

      history.assignAll(currentHistory);

      final List<Map<String, dynamic>> jsonList = currentHistory
          .map((r) => r.toJson())
          .toList();
      await box.write(storageKey, jsonEncode(jsonList));

      CustomSnackBar.success('Designs saved to beauty diary');
    } catch (e) {
      debugPrint('Save Error: $e');
      CustomSnackBar.error('Failed to save designs');
    }
  }

  void loadHistory() {
    final stored = box.read(storageKey);
    if (stored != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(stored);
        history.assignAll(
          jsonList.map((j) => NailArtResult.fromJson(j)).toList(),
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
  
  void deleteDesign(int index) {
    history.removeAt(index);
    final List<Map<String, dynamic>> jsonList = history.map((r) => r.toJson()).toList();
    box.write(storageKey, jsonEncode(jsonList));
  }

  @override
  void onClose() {
    paletteController.dispose();
    super.onClose();
  }
}

class NailArtResult {
  final String occasion;
  final String shape;
  final String skillLevel;
  final String colorPalette;
  final List<NailArtDesign> designs;
  final String? date;

  NailArtResult({
    required this.occasion,
    required this.shape,
    required this.skillLevel,
    required this.colorPalette,
    required this.designs,
    this.date,
  });

  factory NailArtResult.fromJson(Map<String, dynamic> json) {
    return NailArtResult(
      occasion: json['occasion'] ?? '',
      shape: json['shape'] ?? '',
      skillLevel: json['skillLevel'] ?? '',
      colorPalette: json['colorPalette'] ?? '',
      designs:
          (json['designs'] as List?)
              ?.map((d) => NailArtDesign.fromJson(d))
              .toList() ??
          [],
      date: json['date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'occasion': occasion,
      'shape': shape,
      'skillLevel': skillLevel,
      'colorPalette': colorPalette,
      'designs': designs.map((d) => d.toJson()).toList(),
      'date': date,
    };
  }
}
