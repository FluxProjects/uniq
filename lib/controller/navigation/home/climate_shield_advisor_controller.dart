import 'package:get/get.dart';
import 'dart:math';

class WeatherData {
  final double temperature;
  final int? humidity;
  final int? uvIndex;
  final String date;

  WeatherData({
    required this.temperature,
    this.humidity,
    this.uvIndex,
    required this.date,
  });
}

class OptionalProduct {
  final String type;
  final String why;

  OptionalProduct({required this.type, required this.why});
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
}

class ClimateShieldAdvisorController extends GetxController {
  final weather = Rx<WeatherData?>(null);
  final advisor = Rx<AdvisorResponse?>(null);
  final isLoading = false.obs;
  final _random = Random();

  final List<String> _morningAdvice = [
    "Apply a broad-spectrum SPF 30+ sunscreen 15 minutes before going outside. The high UV index today means extra protection is essential.",
    "Start with a gentle vitamin C serum followed by moisturizer with SPF. Today's weather calls for antioxidant protection.",
    "Use a lightweight, oil-free moisturizer with SPF 50. The humidity will help maintain hydration while protecting from UV.",
    "Apply a hydrating primer with SPF before makeup. The dry air today requires extra moisture barrier protection.",
    "Use a gentle cleanser followed by hyaluronic acid serum and broad-spectrum sunscreen for today's conditions.",
  ];

  final List<String> _eveningAdvice = [
    "Use a gentle hydrating cleanser followed by a lightweight moisturizer. The humidity will help maintain skin moisture overnight.",
    "Remove makeup thoroughly with micellar water, then apply a nourishing night cream with ceramides.",
    "Double cleanse and use a hydrating overnight mask. The dry conditions today depleted your skin's moisture.",
    "Apply a gentle exfoliating toner followed by a rich night moisturizer to repair today's environmental damage.",
    "Use a soothing cleanser and apply aloe vera gel before your night cream to calm any sun exposure.",
  ];

  final List<OptionalProduct> _products = [
    OptionalProduct(
      type: "Antioxidant Serum",
      why:
          "Vitamin C serum can help protect against environmental damage from today's high UV exposure",
    ),
    OptionalProduct(
      type: "Hydrating Mist",
      why:
          "A facial mist will help combat the dry air and maintain skin hydration throughout the day",
    ),
    OptionalProduct(
      type: "Niacinamide Serum",
      why:
          "Helps control oil production and minimize pores in today's humid conditions",
    ),
    OptionalProduct(
      type: "Cooling Gel Moisturizer",
      why:
          "Perfect for hot weather to soothe and hydrate without feeling heavy",
    ),
    OptionalProduct(
      type: "Lip Balm with SPF",
      why: "Don't forget lip protection in today's strong UV conditions",
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    fetchAdvice();
  }

  Future<void> fetchAdvice() async {
    isLoading.value = true;

    try {
      await Future.delayed(const Duration(seconds: 2));

      // Generate random weather data for different climates
      final temp =
          -30.0 + _random.nextDouble() * 80; // -30°C to 50°C (Siberia to Qatar)
      final humidity = 10 + _random.nextInt(80); // 10-90%
      final uvIndex = temp > 20
          ? 5 + _random.nextInt(6)
          : 1 + _random.nextInt(4); // Higher UV in hot climates

      weather.value = WeatherData(
        temperature: temp,
        humidity: humidity,
        uvIndex: uvIndex,
        date: DateTime.now().toIso8601String(),
      );

      // Generate climate-specific advice
      advisor.value = AdvisorResponse(
        morning: _getMorningAdvice(temp, humidity, uvIndex),
        evening: _getEveningAdvice(temp, humidity),
        optionalProduct: _getOptionalProduct(temp, humidity, uvIndex),
      );
    } catch (e) {
      // Fallback data
      weather.value = WeatherData(
        temperature: 25.0,
        humidity: 60,
        uvIndex: 5,
        date: DateTime.now().toIso8601String(),
      );

      advisor.value = AdvisorResponse(
        morning:
            "Start with a gentle cleanser and apply moisturizer with SPF protection.",
        evening: "Remove makeup thoroughly and apply a nourishing night cream.",
      );
    } finally {
      isLoading.value = false;
    }
  }

  String _getMorningAdvice(double temp, int humidity, int uvIndex) {
    if (temp < 0) {
      // Siberian cold
      return "Apply a rich, occlusive moisturizer and lip balm before going outside. Cold air strips moisture from skin rapidly.";
    } else if (temp < 10) {
      // Cold climate
      return "Use a heavy moisturizer with ceramides and apply SPF 30+. Cold, dry air requires extra barrier protection.";
    } else if (temp > 40) {
      // Qatar extreme heat
      return "Apply SPF 50+ sunscreen 30 minutes before sun exposure. Use cooling gel moisturizer to prevent overheating.";
    } else if (temp > 30) {
      // Hot climate
      return "Use lightweight, oil-free SPF 50+ and apply cooling mist throughout the day. High temperatures increase oil production.";
    } else if (humidity > 70) {
      // Humid conditions
      return "Apply oil-free moisturizer with niacinamide and SPF 30+. High humidity can clog pores without proper care.";
    } else {
      // Moderate climate
      return "Apply broad-spectrum SPF 30+ after your regular moisturizer. Perfect weather for standard skincare routine.";
    }
  }

  String _getEveningAdvice(double temp, int humidity) {
    if (temp < 0) {
      // Siberian cold
      return "Use a gentle, cream-based cleanser and apply thick night cream. Indoor heating can further dry your skin.";
    } else if (temp < 10) {
      // Cold climate
      return "Double cleanse and use a rich night moisturizer with hyaluronic acid to repair cold weather damage.";
    } else if (temp > 40) {
      // Qatar extreme heat
      return "Cleanse with cooling gel and apply aloe vera followed by lightweight night moisturizer. Cool skin after heat exposure.";
    } else if (temp > 30) {
      // Hot climate
      return "Use salicylic acid cleanser to remove excess oil, then apply gel-based night moisturizer.";
    } else if (humidity > 70) {
      // Humid conditions
      return "Cleanse thoroughly to remove sweat and pollutants, then use a lightweight, non-comedogenic night cream.";
    } else {
      // Moderate climate
      return "Remove makeup with micellar water, cleanse gently, and apply your regular night moisturizer.";
    }
  }

  OptionalProduct? _getOptionalProduct(double temp, int humidity, int uvIndex) {
    if (temp < 0) {
      return OptionalProduct(
        type: "Facial Oil",
        why:
            "Essential for extreme cold protection - creates barrier against harsh winds and freezing temperatures",
      );
    } else if (temp > 40) {
      return OptionalProduct(
        type: "Cooling Face Mist",
        why:
            "Provides instant relief from extreme heat and helps maintain skin temperature in desert conditions",
      );
    } else if (uvIndex > 8) {
      return OptionalProduct(
        type: "Zinc Oxide Sunscreen",
        why:
            "Physical sunscreen provides maximum protection against intense UV radiation",
      );
    } else if (humidity > 80) {
      return OptionalProduct(
        type: "Clay Mask",
        why:
            "Weekly use helps control excess oil and prevent clogged pores in high humidity",
      );
    } else if (humidity < 30) {
      return OptionalProduct(
        type: "Hydrating Serum",
        why:
            "Hyaluronic acid serum combats dry air and maintains skin moisture levels",
      );
    }
    return _random.nextBool()
        ? _products[_random.nextInt(_products.length)]
        : null;
  }

  Future<void> refreshAdvice() async {
    await fetchAdvice();
  }
}
