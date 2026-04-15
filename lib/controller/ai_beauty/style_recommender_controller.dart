import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../backend/model/ai_beauty/style_recommender_model.dart';
import '../../backend/utils/custom_snackbar.dart';

class StyleRecommenderController extends GetxController {
  var selectedLength = Rxn<String>();
  var selectedTexture = Rxn<String>();
  var selectedShape = Rxn<String>();

  var isGenerating = false.obs;
  var recommendations = <StyleRecommendation>[].obs;

  final List<HairAttribute> hairLengths = [
    HairAttribute(id: 'short', name: 'Short', icon: Icons.content_cut),
    HairAttribute(
      id: 'medium',
      name: 'Medium',
      icon: Icons.straighten,
    ), // Approximate for straighten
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
    HairAttribute(
      id: 'oval',
      name: 'Oval',
      icon: Icons.panorama_fish_eye,
    ), // Approximate
    HairAttribute(
      id: 'round',
      name: 'Round',
      icon: Icons.radio_button_unchecked,
    ),
    HairAttribute(id: 'square', name: 'Square', icon: Icons.crop_square),
    HairAttribute(id: 'heart', name: 'Heart', icon: Icons.favorite),
    HairAttribute(id: 'diamond', name: 'Diamond', icon: Icons.change_history),
  ];

  Future<void> generateStyles() async {
    if (selectedLength.value == null ||
        selectedTexture.value == null ||
        selectedShape.value == null) {
      CustomSnackBar.error('Select length, texture & face shape');
      return;
    }

    isGenerating.value = true;
    recommendations.clear();

    try {
      final response = await http.post(
        Uri.parse('https://api.a0.dev/ai/llm'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'messages': [
            {
              'role': 'system',
              'content':
                  'You are an expert hairstylist AI. Given JSON { length, texture, faceShape }, return ONLY a JSON array of 20 hairstyle recommendations. Each item must have keys: name (string), description (string, max 18 words), image_prompt (string describing the hairstyle for image generation). Return valid JSON only, no explanation, no markdown.',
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

      bool success = false;

      if (response.statusCode == 200) {
        try {
          final data = jsonDecode(response.body);
          String raw = data['completion'];

          final regex = RegExp(r'\[[\s\S]*\]');
          final match = regex.firstMatch(raw);
          if (match != null) {
            raw = match.group(0)!;
          }

          final List<dynamic> parsed = jsonDecode(raw);
          if (parsed.length >= 8) {
            recommendations.value = parsed
                .map((e) => StyleRecommendation.fromJson(e))
                .toList();
            success = true;
          }
        } catch (e) {
          debugPrint('Parse Error: $e');
        }
      }

      if (!success) {
        _useFallbackData();
        CustomSnackBar.info('AI unavailable or limited – using curated styles');
      } else {
        // Cap at 20 if API returned more
        if (recommendations.length > 20) {
          recommendations.value = recommendations.sublist(0, 20);
        }
        // If API returned between 8 and 20, we can pad with fallback, but let's just stick to what API gave if >8
      }
    } catch (e) {
      debugPrint('API Error: $e');
      _useFallbackData();
      CustomSnackBar.error('Something went wrong, using curated styles');
    } finally {
      isGenerating.value = false;
    }
  }

  void _useFallbackData() {
    final List<Map<String, String>> fallback = [
      {
        'name': 'Blunt Bob',
        'description':
            'Sleek chin-length cut with blunt ends for a modern edge.',
        'image_prompt':
            'blunt bob sleek chin-length haircut high fashion studio lighting',
      },
      {
        'name': 'Soft Layered Bob',
        'description':
            'Chin-length bob with subtle layers adding movement and volume.',
        'image_prompt':
            'soft layered bob hairstyle chestnut hair studio portrait',
      },
      {
        'name': 'A-Line Lob',
        'description':
            'Long bob slightly shorter at the back for a structured silhouette.',
        'image_prompt': 'a-line lob haircut long bob classy salon light',
      },
      {
        'name': 'Textured Pixie',
        'description':
            'Short pixie cut with tousled texture for a chic modern look.',
        'image_prompt': 'textured pixie cut brunette high fashion',
      },
      {
        'name': 'Curtain Bangs',
        'description':
            'Face-framing fringe blending seamlessly into shoulder-length layers.',
        'image_prompt': 'curtain bangs shoulder length hairstyle salon',
      },
      {
        'name': 'Beachy Waves',
        'description':
            'Loose medium waves offering effortless, sun-kissed texture.',
        'image_prompt': 'medium length beachy waves hairstyle natural light',
      },
      {
        'name': 'Long Layers',
        'description':
            'Long layered cut with soft face-framing strands enhancing shape.',
        'image_prompt':
            'long layers face framing hairstyle glossy hair closeup',
      },
      {
        'name': 'Feathered Shag',
        'description': 'Layered shag with feathered ends for rock-chic volume.',
        'image_prompt': 'feathered shag haircut retro modern fashion',
      },
      {
        'name': 'Ballerina Bun',
        'description':
            'Sleek high bun perfect for formal events and clean silhouettes.',
        'image_prompt': 'sleek ballerina bun updo high fashion editorial',
      },
      {
        'name': 'Low Messy Bun',
        'description':
            'Relaxed low bun with textured pieces for effortless elegance.',
        'image_prompt': 'low messy bun textured pieces salon lighting',
      },
      {
        'name': 'Braided Crown',
        'description':
            'Crown braid wrapping the head for a romantic, refined look.',
        'image_prompt': 'braided crown hairstyle romantic editorial',
      },
      {
        'name': 'Halo Braid',
        'description':
            'Circular braid with soft tendrils for a goddess-like finish.',
        'image_prompt': 'halo braid goddess hairstyle soft lighting',
      },
      {
        'name': 'Slicked Back',
        'description':
            'Sleek wet-look hair pushed away from the face for bold style.',
        'image_prompt': 'slicked back wet look hairstyle runway',
      },
      {
        'name': 'High Ponytail',
        'description': 'Polished high ponytail with volume at the crown.',
        'image_prompt': 'high ponytail polished salon lighting beauty magazine',
      },
      {
        'name': 'Side Swept Curls',
        'description': 'Voluminous curls swept to one side for glam occasions.',
        'image_prompt': 'side swept curls glamorous editorial',
      },
      {
        'name': 'Grown-Out Pixie',
        'description':
            'Short cut grown slightly longer for softer texture and versatility.',
        'image_prompt': 'grown-out pixie haircut soft texture fashion',
      },
      {
        'name': 'Vintage Waves',
        'description':
            'Old-Hollywood S waves for timeless elegance and glamour.',
        'image_prompt': 'vintage hollywood waves red carpet glamour',
      },
      {
        'name': 'Half-Up Topknot',
        'description':
            'Half-up style with topknot for a youthful and stylish vibe.',
        'image_prompt': 'half-up topknot hairstyle casual chic',
      },
      {
        'name': 'Box Braids',
        'description':
            'Protective long braids for low-maintenance and bold statements.',
        'image_prompt': 'box braids long protective style fashion',
      },
      {
        'name': 'Twist-Out',
        'description':
            'Defined textured twist-out enhancing natural curl pattern.',
        'image_prompt': 'twist-out natural curls defined texture beauty studio',
      },
    ];

    // Merge logic: ensure we validly populate recommendations
    // If existing recommendations are somehow partial, we could merge, but here we just replace or append if empty
    if (recommendations.length < 8) {
      // Filter out duplicates if any
      final currentNames = recommendations.map((r) => r.name).toSet();
      for (var item in fallback) {
        if (!currentNames.contains(item['name'])) {
          recommendations.add(StyleRecommendation.fromJson(item));
        }
        if (recommendations.length >= 20) break;
      }
    }
  }

  void reset() {
    recommendations.clear();
    // selectedLength.value = null; // Option to keep selections or not. Code says "Start Over" resets state? The React code just clears recommendations.
    // "setRecommendations([])" in React code only clears results to show input form again.
  }
}
