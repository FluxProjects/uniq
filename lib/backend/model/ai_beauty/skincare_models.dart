import 'package:flutter/material.dart';

class RoutineStep {
  final int? step;
  final String name;
  final String description;
  final List<String> ingredients;
  final String benefit;
  final String? frequency;

  RoutineStep({
    this.step,
    required this.name,
    required this.description,
    required this.ingredients,
    required this.benefit,
    this.frequency,
  });

  factory RoutineStep.fromJson(Map<String, dynamic> json) {
    return RoutineStep(
      step: json['step'],
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      ingredients: List<String>.from(json['ingredients'] ?? []),
      benefit: json['benefit'] ?? '',
      frequency: json['frequency'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'step': step,
      'name': name,
      'description': description,
      'ingredients': ingredients,
      'benefit': benefit,
      'frequency': frequency,
    };
  }
}

class Routine {
  final SkinType skinType;
  final List<Concern> concerns;
  final List<RoutineStep> morningRoutine;
  final List<RoutineStep> eveningRoutine;
  final List<RoutineStep> weeklyTreatments;
  final String? date;

  Routine({
    required this.skinType,
    required this.concerns,
    required this.morningRoutine,
    required this.eveningRoutine,
    required this.weeklyTreatments,
    this.date,
  });

  factory Routine.fromJson(Map<String, dynamic> json) {
    return Routine(
      skinType: SkinType.fromJson(json['skinType']),
      concerns: (json['concerns'] as List)
          .map((i) => Concern.fromJson(i))
          .toList(),
      morningRoutine: (json['morningRoutine'] as List)
          .map((i) => RoutineStep.fromJson(i))
          .toList(),
      eveningRoutine: (json['eveningRoutine'] as List)
          .map((i) => RoutineStep.fromJson(i))
          .toList(),
      weeklyTreatments: (json['weeklyTreatments'] as List)
          .map((i) => RoutineStep.fromJson(i))
          .toList(),
      date: json['date'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'skinType': skinType.toJson(),
      'concerns': concerns.map((i) => i.toJson()).toList(),
      'morningRoutine': morningRoutine.map((i) => i.toJson()).toList(),
      'eveningRoutine': eveningRoutine.map((i) => i.toJson()).toList(),
      'weeklyTreatments': weeklyTreatments.map((i) => i.toJson()).toList(),
      'date': date,
    };
  }
}

class SkinType {
  final String id;
  final String name;
  final IconData? iconData;
  final String iconName; // For serialization

  SkinType({
    required this.id,
    required this.name,
    this.iconData,
    required this.iconName,
  });

  factory SkinType.fromJson(Map<String, dynamic> json) {
    return SkinType(
      id: json['id'],
      name: json['name'],
      iconName: json['icon'],
      iconData: _getIconData(json['icon']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'icon': iconName};
  }

  static IconData _getIconData(String name) {
    switch (name) {
      case 'grain':
        return Icons.grain;
      case 'opacity':
        return Icons.opacity;
      case 'tonality':
        return Icons.tonality;
      case 'check-circle':
        return Icons.check_circle;
      case 'healing':
        return Icons.healing;
      default:
        return Icons.circle;
    }
  }
}

class Concern {
  final String id;
  final String name;
  final IconData? iconData;
  final String iconName;

  Concern({
    required this.id,
    required this.name,
    this.iconData,
    required this.iconName,
  });

  factory Concern.fromJson(Map<String, dynamic> json) {
    return Concern(
      id: json['id'],
      name: json['name'],
      iconName: json['icon'],
      iconData: _getIconData(json['icon']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'icon': iconName};
  }

  static IconData _getIconData(String name) {
    switch (name) {
      case 'coronavirus':
        return Icons.coronavirus;
      case 'access-time':
        return Icons.access_time;
      case 'blur-on':
        return Icons.blur_on;
      case 'whatshot':
        return Icons.whatshot;
      case 'waves':
        return Icons.waves;
      case 'blur-circular':
        return Icons.blur_circular;
      case 'texture':
        return Icons.texture;
      case 'brightness-low':
        return Icons.brightness_low;
      default:
        return Icons.circle;
    }
  }
}
