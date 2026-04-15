import 'dart:convert';
import 'package:flutter/material.dart'; // For debugPrint/Icons
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import '../../backend/utils/custom_snackbar.dart';
import 'package:uniq/backend/model/ai_beauty/skincare_models.dart';
import '../../views/dashboard/home/ai_beauty/skincare_routine_results_screen.dart';

class SkincareController extends GetxController {
  final box = GetStorage();
  final String storageKey = 'routineHistory';

  var selectedSkinType = Rxn<String>();
  var selectedConcerns = <String>[].obs;
  var isGenerating = false.obs;
  var isSaving = false.obs;
  var routine = Rxn<Routine>();
  var history = <Routine>[].obs;
  var viewingHistory = false.obs;

  final List<SkinType> skinTypes = [
    SkinType(id: 'dry', name: 'Dry', iconName: 'grain', iconData: Icons.grain),
    SkinType(
      id: 'oily',
      name: 'Oily',
      iconName: 'opacity',
      iconData: Icons.opacity,
    ),
    SkinType(
      id: 'combination',
      name: 'Combination',
      iconName: 'tonality',
      iconData: Icons.tonality,
    ),
    SkinType(
      id: 'normal',
      name: 'Normal',
      iconName: 'check-circle',
      iconData: Icons.check_circle,
    ),
    SkinType(
      id: 'sensitive',
      name: 'Sensitive',
      iconName: 'healing',
      iconData: Icons.healing,
    ),
  ];

  final List<Concern> skinConcerns = [
    Concern(
      id: 'acne',
      name: 'Acne',
      iconName: 'coronavirus',
      iconData: Icons.coronavirus,
    ),
    Concern(
      id: 'anti_aging',
      name: 'Anti-Aging',
      iconName: 'access-time',
      iconData: Icons.access_time,
    ),
    Concern(
      id: 'dark_spots',
      name: 'Dark Spots',
      iconName: 'blur-on',
      iconData: Icons.blur_on,
    ),
    Concern(
      id: 'redness',
      name: 'Redness',
      iconName: 'whatshot',
      iconData: Icons.whatshot,
    ),
    Concern(
      id: 'dryness',
      name: 'Dryness',
      iconName: 'waves',
      iconData: Icons.waves,
    ),
    Concern(
      id: 'pores',
      name: 'Large Pores',
      iconName: 'blur-circular',
      iconData: Icons.blur_circular,
    ),
    Concern(
      id: 'texture',
      name: 'Texture',
      iconName: 'texture',
      iconData: Icons.texture,
    ),
    Concern(
      id: 'dullness',
      name: 'Dullness',
      iconName: 'brightness-low',
      iconData: Icons.brightness_low,
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    loadHistory();
  }

  void toggleConcern(String id) {
    if (selectedConcerns.contains(id)) {
      selectedConcerns.remove(id);
    } else {
      if (selectedConcerns.length < 3) {
        selectedConcerns.add(id);
      } else {
        CustomSnackBar.error('Select up to 3 concerns');
      }
    }
  }

  Future<void> generateRoutine() async {
    if (selectedSkinType.value == null) {
      CustomSnackBar.error('Please select your skin type');
      return;
    }
    if (selectedConcerns.isEmpty) {
      CustomSnackBar.error('Please select at least one concern');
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
                  'You are a skincare routine generator. Input: a JSON string containing { skinType: string, concerns: string[] }. Output: ONLY a JSON object with keys: skinType (object with id, name, icon), concerns (array of objects with id, name, icon), morningRoutine (array of steps with step:number, name:string, description:string, ingredients:string[], benefit:string), eveningRoutine (same structure), weeklyTreatments (array of treatments with name:string, description:string, ingredients:string[], benefit:string, frequency:string). Return valid JSON only, without any additional text, markdown, or code fences.',
            },
            {
              'role': 'user',
              'content': jsonEncode({
                'skinType': selectedSkinType.value,
                'concerns': selectedConcerns,
              }),
            },
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        String raw = data['completion'];

        // Sanitize response if it contains markdown or extra text
        // RegExp to match the JSON object
        final regex = RegExp(r'\{[\s\S]*\}');
        final match = regex.firstMatch(raw);
        if (match != null) {
          raw = match.group(0)!;
        }

        try {
          final parsed = jsonDecode(raw);
          routine.value = Routine.fromJson(parsed);
          CustomSnackBar.success('Routine generated!');
          Get.to(() => SkincareRoutineResultsScreen());
        } catch (e) {
          debugPrint('JSON Parse Error: $e');
          debugPrint('Raw Response: $raw');
          CustomSnackBar.error('Failed to parse routine.');
        }
      } else if (response.statusCode == 504) {
        CustomSnackBar.error(
          'Server is busy (Timeout). Please try again in a moment.',
        );
      } else {
        CustomSnackBar.error(
          'Failed to generate routine. Status: ${response.statusCode}',
        );
      }
    } catch (e) {
      debugPrint('API Error: $e');
      if (e.toString().contains('Timeout') || e.toString().contains('504')) {
        CustomSnackBar.error('Request timed out. Please try again.');
      } else {
        CustomSnackBar.error('Something went wrong. Please check connection.');
      }
    } finally {
      isGenerating.value = false;
    }
  }

  Future<void> saveRoutine() async {
    if (routine.value == null) return;
    isSaving.value = true;
    try {
      final currentRoutine = routine.value!;
      // Create a copy with date
      final routineToSave = Routine(
        skinType: currentRoutine.skinType,
        concerns: currentRoutine.concerns,
        morningRoutine: currentRoutine.morningRoutine,
        eveningRoutine: currentRoutine.eveningRoutine,
        weeklyTreatments: currentRoutine.weeklyTreatments,
        date: DateTime.now().toIso8601String(),
      );

      List<Routine> currentHistory = List.from(history);
      currentHistory.insert(0, routineToSave);
      if (currentHistory.length > 10) {
        currentHistory = currentHistory.sublist(0, 10);
      }

      history.assignAll(currentHistory);

      final List<Map<String, dynamic>> jsonList = currentHistory
          .map((r) => r.toJson())
          .toList();
      await box.write(storageKey, jsonEncode(jsonList));

      CustomSnackBar.success('Routine saved to history');
    } catch (e) {
      debugPrint('Save Error: $e');
      CustomSnackBar.error('Failed to save routine');
    } finally {
      isSaving.value = false;
    }
  }

  void loadHistory() {
    final stored = box.read(storageKey);
    if (stored != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(stored);
        history.assignAll(jsonList.map((j) => Routine.fromJson(j)).toList());
      } catch (e) {
        debugPrint('Load Error: $e');
      }
    }
  }

  void clearHistory() {
    box.remove(storageKey);
    history.clear();
    Get.back(); // close dialog if open
  }

  void deleteRoutine(int index) {
    history.removeAt(index);
    final List<Map<String, dynamic>> jsonList = history
        .map((r) => r.toJson())
        .toList();
    box.write(storageKey, jsonEncode(jsonList));
  }
}
