import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:get_storage/get_storage.dart';
import 'package:geolocator/geolocator.dart';
import '../../../backend/utils/custom_snackbar.dart';

class PollutionGuardAdvisorController extends GetxController {
  final box = GetStorage();
  final String storageKey = 'pollutionAdviceHistory';

  var isLoading = false.obs;
  var airQualityData = Rxn<AirQualityData>();
  var advisorResponse = Rxn<AdvisorResponse>();
  var history = <PollutionAdviceResult>[].obs;
  var viewingHistory = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadHistory();
    fetchAdvice();
  }

  Future<void> fetchAdvice() async {
    isLoading.value = true;

    try {
      // Get location
      Position? position = await _getCurrentLocation();
      double lat = position?.latitude ?? 25.2854; // Default to Doha
      double lon = position?.longitude ?? 51.5310;

      // Get air quality data (mock data for now)
      final airQuality = AirQualityData(
        aqiValue: 85,
        aqiDesc: 'Moderate',
        pm25: 35.2,
        no2: 42.1,
        location: 'Current Location',
      );
      airQualityData.value = airQuality;

      // Get AI advice
      final response = await http.post(
        Uri.parse('https://api.a0.dev/ai/llm'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'messages': [
            {
              'role': 'system',
              'content':
                  'You are a board-certified dermatologist and trichologist. Using the user\'s profile & today\'s air-quality, give one morning tweak and one evening tweak plus an optional product suggestion. Output ONLY valid JSON with keys morning, evening, and optionalProduct (optionalProduct may be null). Do NOT include markdown or any other text.',
            },
            {
              'role': 'user',
              'content': jsonEncode({
                'profile': {
                  'skinType': 'unknown',
                  'hairType': 'unknown',
                  'name': 'User',
                },
                'airQuality': airQuality.toJson(),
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

        try {
          final parsed = jsonDecode(raw);
          advisorResponse.value = AdvisorResponse.fromJson(parsed);
        } catch (e) {
          // Fallback with sample data
          advisorResponse.value = _getSampleAdvice();
        }
      } else {
        throw Exception('API Error: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Pollution advisor error: $e');
      advisorResponse.value = _getSampleAdvice();
      CustomSnackBar.info('Using sample pollution advice');
    } finally {
      isLoading.value = false;
    }
  }

  Future<Position?> _getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        CustomSnackBar.info(
          'Location services disabled - using default location',
        );
        return null;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          CustomSnackBar.info(
            'Location permission denied - using default location',
          );
          return null;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        CustomSnackBar.info(
          'Location permission permanently denied - using default location',
        );
        return null;
      }

      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
      );
    } catch (e) {
      debugPrint('Location error: $e');
      return null;
    }
  }

  AdvisorResponse _getSampleAdvice() {
    return AdvisorResponse(
      morning:
          'Apply a lightweight antioxidant serum with Vitamin C to create a protective barrier against pollution particles. Follow with a broad-spectrum SPF 30+ sunscreen.',
      evening:
          'Use a gentle oil-based cleanser to remove pollution buildup, followed by a niacinamide serum to repair daily environmental damage and strengthen your skin barrier.',
      optionalProduct: OptionalProduct(
        type: 'Anti-Pollution Face Mask',
        why:
            'Weekly detox mask with activated charcoal to deep-clean pores from accumulated pollutants and urban dust.',
      ),
    );
  }

  Future<void> saveAdvice() async {
    if (advisorResponse.value == null || airQualityData.value == null) return;

    try {
      final adviceToSave = PollutionAdviceResult(
        airQuality: airQualityData.value!,
        advice: advisorResponse.value!,
        date: DateTime.now().toIso8601String(),
      );

      List<PollutionAdviceResult> currentHistory = List.from(history);
      currentHistory.insert(0, adviceToSave);
      if (currentHistory.length > 10) {
        currentHistory = currentHistory.sublist(0, 10);
      }

      history.assignAll(currentHistory);

      final List<Map<String, dynamic>> jsonList = currentHistory
          .map((r) => r.toJson())
          .toList();
      await box.write(storageKey, jsonEncode(jsonList));

      CustomSnackBar.success('Advice saved to history');
    } catch (e) {
      debugPrint('Save Error: $e');
      CustomSnackBar.error('Failed to save advice');
    }
  }

  void loadHistory() {
    final stored = box.read(storageKey);
    if (stored != null) {
      try {
        final List<dynamic> jsonList = jsonDecode(stored);
        history.assignAll(
          jsonList.map((j) => PollutionAdviceResult.fromJson(j)).toList(),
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

  void deleteAdvice(int index) {
    history.removeAt(index);
    final List<Map<String, dynamic>> jsonList = history
        .map((r) => r.toJson())
        .toList();
    box.write(storageKey, jsonEncode(jsonList));
  }
}

class AirQualityData {
  final int aqiValue;
  final String aqiDesc;
  final double? pm25;
  final double? no2;
  final String location;

  AirQualityData({
    required this.aqiValue,
    required this.aqiDesc,
    this.pm25,
    this.no2,
    required this.location,
  });

  factory AirQualityData.fromJson(Map<String, dynamic> json) {
    return AirQualityData(
      aqiValue: json['aqiValue'] ?? 0,
      aqiDesc: json['aqiDesc'] ?? 'Unknown',
      pm25: json['pm25']?.toDouble(),
      no2: json['no2']?.toDouble(),
      location: json['location'] ?? 'Unknown',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'aqiValue': aqiValue,
      'aqiDesc': aqiDesc,
      'pm25': pm25,
      'no2': no2,
      'location': location,
    };
  }
}

class AdvisorResponse {
  final String morning;
  final String evening;
  final OptionalProduct? optionalProduct;

  AdvisorResponse({
    required this.morning,
    required this.evening,
    this.optionalProduct,
  });

  factory AdvisorResponse.fromJson(Map<String, dynamic> json) {
    return AdvisorResponse(
      morning: json['morning'] ?? '',
      evening: json['evening'] ?? '',
      optionalProduct: json['optionalProduct'] != null
          ? OptionalProduct.fromJson(json['optionalProduct'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'morning': morning,
      'evening': evening,
      'optionalProduct': optionalProduct?.toJson(),
    };
  }
}

class OptionalProduct {
  final String type;
  final String why;

  OptionalProduct({required this.type, required this.why});

  factory OptionalProduct.fromJson(Map<String, dynamic> json) {
    return OptionalProduct(type: json['type'] ?? '', why: json['why'] ?? '');
  }

  Map<String, dynamic> toJson() {
    return {'type': type, 'why': why};
  }
}

class PollutionAdviceResult {
  final AirQualityData airQuality;
  final AdvisorResponse advice;
  final String? date;

  PollutionAdviceResult({
    required this.airQuality,
    required this.advice,
    this.date,
  });

  factory PollutionAdviceResult.fromJson(Map<String, dynamic> json) {
    return PollutionAdviceResult(
      airQuality: AirQualityData.fromJson(json['airQuality']),
      advice: AdvisorResponse.fromJson(json['advice']),
      date: json['date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'airQuality': airQuality.toJson(),
      'advice': advice.toJson(),
      'date': date,
    };
  }
}
