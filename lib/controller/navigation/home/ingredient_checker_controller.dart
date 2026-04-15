import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import '../../../backend/utils/custom_snackbar.dart';

class IngredientCheckerController extends GetxController {
  final box = GetStorage();
  final String storageKey = 'ingredientCheckHistory';
  final TextEditingController textController = TextEditingController();

  var ingredientsText = ''.obs;
  var isAnalyzing = false.obs;
  var analysisResult = Rxn<IngredientAnalysisResult>();
  var history = <IngredientAnalysisResult>[].obs;
  var viewingHistory = false.obs;

  final List<String> exampleIngredients = [
    "Water, Glycerin, Niacinamide, Hyaluronic Acid",
    "Aqua, Dimethicone, Fragrance, Parabens, Sulfates",
    "Retinol, Vitamin C, Salicylic Acid, Ceramides",
  ];

  @override
  void onInit() {
    super.onInit();
    loadHistory();
  }

  Future<void> analyzeIngredients() async {
    if (ingredientsText.value.trim().isEmpty) {
      CustomSnackBar.error('Please enter ingredients');
      return;
    }

    isAnalyzing.value = true;

    try {
      final response = await http.post(
        Uri.parse('https://api.a0.dev/ai/llm'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'messages': [
            {
              'role': 'system',
              'content':
                  'You are a cosmetic chemist. Given comma-separated ingredients, return ONLY a JSON object: { ingredients: [{ name: string, function: string, safe: boolean, notes: string }], alternatives: [string] }. No extra text.',
            },
            {'role': 'user', 'content': ingredientsText.value},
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

        try {
          final parsed = jsonDecode(raw);
          analysisResult.value = IngredientAnalysisResult.fromJson(parsed);
          CustomSnackBar.success('Analysis complete');
        } catch (e) {
          // Fallback with sample data
          analysisResult.value = _getSampleAnalysis();
          CustomSnackBar.info('Using sample analysis data');
        }
      } else {
        throw Exception('API Error: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Ingredient analysis error: $e');
      analysisResult.value = _getSampleAnalysis();
      CustomSnackBar.info('Using sample analysis data');
    } finally {
      isAnalyzing.value = false;
    }
  }

  IngredientAnalysisResult _getSampleAnalysis() {
    return IngredientAnalysisResult(
      ingredients: [
        IngredientInfo(
          name: 'Water',
          function: 'Solvent and base',
          safe: true,
          notes: 'Essential hydrating ingredient',
        ),
        IngredientInfo(
          name: 'Glycerin',
          function: 'Humectant',
          safe: true,
          notes: 'Draws moisture to skin',
        ),
        IngredientInfo(
          name: 'Fragrance',
          function: 'Scent enhancer',
          safe: false,
          notes: 'May cause allergic reactions or skin sensitivity',
        ),
        IngredientInfo(
          name: 'Parabens',
          function: 'Preservative',
          safe: false,
          notes: 'Potential hormone disruptor, avoid during pregnancy',
        ),
      ],
      alternatives: [
        'Natural preservatives like Vitamin E',
        'Essential oils instead of synthetic fragrance',
        'Phenoxyethanol as paraben alternative',
        'Benzyl alcohol for preservation',
      ],
    );
  }

  void useExampleIngredients(String example) {
    ingredientsText.value = example;
    textController.text = example;
  }

  Future<void> saveAnalysis() async {
    if (analysisResult.value == null) return;

    try {
      final analysisToSave = IngredientAnalysisResult(
        ingredients: analysisResult.value!.ingredients,
        alternatives: analysisResult.value!.alternatives,
        originalText: ingredientsText.value,
        date: DateTime.now().toIso8601String(),
      );

      List<IngredientAnalysisResult> currentHistory = List.from(history);
      currentHistory.insert(0, analysisToSave);
      if (currentHistory.length > 10) {
        currentHistory = currentHistory.sublist(0, 10);
      }

      history.assignAll(currentHistory);

      final List<Map<String, dynamic>> jsonList = currentHistory
          .map((r) => r.toJson())
          .toList();
      await box.write(storageKey, jsonEncode(jsonList));

      CustomSnackBar.success('Analysis saved to history');
    } catch (e) {
      debugPrint('Save Error: $e');
      CustomSnackBar.error('Failed to save analysis');
    }
  }

  void loadHistory() {
    final stored = box.read(storageKey);
    if (stored != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(stored);
        history.assignAll(
          jsonList.map((j) => IngredientAnalysisResult.fromJson(j)).toList(),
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

  void deleteAnalysis(int index) {
    history.removeAt(index);
    final List<Map<String, dynamic>> jsonList = history
        .map((r) => r.toJson())
        .toList();
    box.write(storageKey, jsonEncode(jsonList));
  }

  void reset() {
    analysisResult.value = null;
    ingredientsText.value = '';
    textController.clear();
  }

  @override
  void onClose() {
    textController.dispose();
    super.onClose();
  }
}

class IngredientAnalysisResult {
  final List<IngredientInfo> ingredients;
  final List<String> alternatives;
  final String? originalText;
  final String? date;

  IngredientAnalysisResult({
    required this.ingredients,
    required this.alternatives,
    this.originalText,
    this.date,
  });

  factory IngredientAnalysisResult.fromJson(Map<String, dynamic> json) {
    return IngredientAnalysisResult(
      ingredients:
          (json['ingredients'] as List?)
              ?.map((i) => IngredientInfo.fromJson(i))
              .toList() ??
          [],
      alternatives: List<String>.from(json['alternatives'] ?? []),
      originalText: json['originalText'],
      date: json['date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ingredients': ingredients.map((i) => i.toJson()).toList(),
      'alternatives': alternatives,
      'originalText': originalText,
      'date': date,
    };
  }
}

class IngredientInfo {
  final String name;
  final String function;
  final bool safe;
  final String? notes;

  IngredientInfo({
    required this.name,
    required this.function,
    required this.safe,
    this.notes,
  });

  factory IngredientInfo.fromJson(Map<String, dynamic> json) {
    return IngredientInfo(
      name: json['name'] ?? '',
      function: json['function'] ?? '',
      safe: json['safe'] ?? true,
      notes: json['notes'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'function': function, 'safe': safe, 'notes': notes};
  }
}
