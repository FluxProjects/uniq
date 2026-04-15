import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import '../../../backend/model/ai_beauty/makeup_model.dart';
import '../../../backend/utils/custom_snackbar.dart';

class MakeupLookGeneratorController extends GetxController {
  final box = GetStorage();
  final String storageKey = 'makeupLookHistory';
  /* ---------- Static option data ---------- */
  final List<Map<String, dynamic>> looks = [
    {'id': 'natural', 'name': 'Natural', 'icon': Icons.face_retouching_natural},
    {'id': 'glam', 'name': 'Glam', 'icon': Icons.flare},
    {'id': 'smokey', 'name': 'Smokey', 'icon': Icons.remove_red_eye},
    {'id': 'boldlip', 'name': 'Bold Lip', 'icon': Icons.color_lens},
  ];

  final List<Map<String, dynamic>> skinTones = [
    {'id': 'fair', 'name': 'Fair', 'icon': Icons.brightness_5},
    {'id': 'medium', 'name': 'Medium', 'icon': Icons.wb_sunny},
    {'id': 'deep', 'name': 'Deep', 'icon': Icons.brightness_4},
  ];

  final List<Map<String, dynamic>> undertones = [
    {'id': 'warm', 'name': 'Warm', 'icon': Icons.whatshot},
    {'id': 'cool', 'name': 'Cool', 'icon': Icons.ac_unit},
    {'id': 'neutral', 'name': 'Neutral', 'icon': Icons.tune},
  ];

  final List<Map<String, dynamic>> occasions = [
    {'id': 'day', 'name': 'Everyday', 'icon': Icons.light_mode},
    {'id': 'evening', 'name': 'Evening', 'icon': Icons.nightlight},
    {'id': 'party', 'name': 'Party', 'icon': Icons.celebration},
    {'id': 'wedding', 'name': 'Wedding', 'icon': Icons.favorite},
  ];

  /* ---------- State ---------- */
  var selectedLook = ''.obs;
  var selectedTone = ''.obs;
  var selectedUndertone = ''.obs;
  var selectedOccasion = ''.obs;
  var isLoading = false.obs;
  var result = Rxn<MakeupLook>();
  var history = <MakeupLookResult>[].obs;
  var viewingHistory = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadHistory();
  }

  void handleGenerate() async {
    if (selectedLook.isEmpty ||
        selectedTone.isEmpty ||
        selectedUndertone.isEmpty ||
        selectedOccasion.isEmpty) {
      CustomSnackBar.error('Please select look, tone, undertone & occasion');
      return;
    }

    isLoading.value = true;
    try {
      final response = await http.post(
        Uri.parse('https://api.a0.dev/ai/llm'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'messages': [
            {
              'role': 'system',
              'content':
                  'You are a professional makeup artist AI. Generate a makeup look JSON based on parameters. Output JSON with keys: image_prompt (string description), colorPalette (array of {name, hex}), stepByStep (array of strings), productRecommendations (array of {brand, product, shade}). Return ONLY valid JSON.',
            },
            {
              'role': 'user',
              'content': jsonEncode({
                'look': selectedLook.value,
                'tone': selectedTone.value,
                'undertone': selectedUndertone.value,
                'occasion': selectedOccasion.value,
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
        result.value = MakeupLook.fromJson(parsed);
        CustomSnackBar.success('Look generated!');
      } else {
        CustomSnackBar.error('Failed to generate look');
      }
    } catch (e) {
      debugPrint('API Error: $e');
      CustomSnackBar.error('Failed to generate look');
    } finally {
      isLoading.value = false;
    }
  }

  int getSelectionCount() {
    int count = 0;
    if (selectedLook.isNotEmpty) count++;
    if (selectedTone.isNotEmpty) count++;
    if (selectedUndertone.isNotEmpty) count++;
    if (selectedOccasion.isNotEmpty) count++;
    return count;
  }

  void reset() {
    result.value = null;
    selectedLook.value = '';
    selectedTone.value = '';
    selectedUndertone.value = '';
    selectedOccasion.value = '';
  }

  Future<void> saveLook() async {
    if (result.value == null) return;

    try {
      final lookToSave = MakeupLookResult(
        look: selectedLook.value,
        tone: selectedTone.value,
        undertone: selectedUndertone.value,
        occasion: selectedOccasion.value,
        makeupLook: result.value!,
        date: DateTime.now().toIso8601String(),
      );

      List<MakeupLookResult> currentHistory = List.from(history);
      currentHistory.insert(0, lookToSave);
      if (currentHistory.length > 10) {
        currentHistory = currentHistory.sublist(0, 10);
      }

      history.assignAll(currentHistory);

      final List<Map<String, dynamic>> jsonList = currentHistory
          .map((r) => r.toJson())
          .toList();
      await box.write(storageKey, jsonEncode(jsonList));

      CustomSnackBar.success('Look saved to beauty diary');
    } catch (e) {
      debugPrint('Save Error: $e');
      CustomSnackBar.error('Failed to save look');
    }
  }

  void loadHistory() {
    final stored = box.read(storageKey);
    if (stored != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(stored);
        history.assignAll(
          jsonList.map((j) => MakeupLookResult.fromJson(j)).toList(),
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
  
  void deleteLook(int index) {
    history.removeAt(index);
    final List<Map<String, dynamic>> jsonList = history.map((r) => r.toJson()).toList();
    box.write(storageKey, jsonEncode(jsonList));
  }
}

class MakeupLookResult {
  final String look;
  final String tone;
  final String undertone;
  final String occasion;
  final MakeupLook makeupLook;
  final String? date;

  MakeupLookResult({
    required this.look,
    required this.tone,
    required this.undertone,
    required this.occasion,
    required this.makeupLook,
    this.date,
  });

  factory MakeupLookResult.fromJson(Map<String, dynamic> json) {
    return MakeupLookResult(
      look: json['look'] ?? '',
      tone: json['tone'] ?? '',
      undertone: json['undertone'] ?? '',
      occasion: json['occasion'] ?? '',
      makeupLook: MakeupLook.fromJson(json['makeupLook'] ?? {}),
      date: json['date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'look': look,
      'tone': tone,
      'undertone': undertone,
      'occasion': occasion,
      'makeupLook': makeupLook.toJson(),
      'date': date,
    };
  }
}
