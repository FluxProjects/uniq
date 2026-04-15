import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../backend/model/ai_beauty/chat_model.dart';
import '../../../backend/utils/custom_snackbar.dart';

class BeautyCoachController extends GetxController {
  final TextEditingController inputController = TextEditingController();
  final ScrollController scrollController = ScrollController();

  var messages = <ChatMessage>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _addInitialMessages();
  }

  void _addInitialMessages() {
    messages.add(
      ChatMessage(
        id: 'init_en',
        content:
            "Hello! I'm your AI Beauty Coach. How can I help you today? You can ask me about:\n\n1. Skincare Recommendations\n2. Makeup Tips\n3. Hair Care Advice\n4. Beauty Product Suggestions\n5. Treatment Recommendations",
        role: 'assistant',
        timestamp: DateTime.now(),
      ),
    );

    messages.add(
      ChatMessage(
        id: 'init_ar',
        content:
            "مرحباً! أنا مستشار الجمال الذكي الخاص بك. كيف يمكنني مساعدتك اليوم؟ يمكنك أن تسألني عن:\n\n١. توصيات العناية بالبشرة\n٢. نصائح المكياج\n٣. نصائح العناية بالشعر\n٤. اقتراحات منتجات التجميل\n٥. توصيات العلاج",
        role: 'assistant',
        timestamp: DateTime.now(),
        isArabic: true,
      ),
    );
  }

  void sendMessage() async {
    final text = inputController.text.trim();
    if (text.isEmpty) return;

    inputController.clear();
    messages.add(
      ChatMessage(
        id: DateTime.now().toString(),
        content: text,
        role: 'user',
        timestamp: DateTime.now(),
      ),
    );

    _scrollToBottom();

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
                  'You are a friendly and knowledgeable AI Beauty Coach. Answer questions about skincare, makeup, haircare, and beauty products. Keep answers concise, helpful, and encouraging.',
            },
            ...messages.map((m) => {'role': m.role, 'content': m.content}),
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final reply = data['completion'];

        messages.add(
          ChatMessage(
            id: DateTime.now().toString(),
            content: reply,
            role: 'assistant',
            timestamp: DateTime.now(),
          ),
        );
      } else {
        CustomSnackBar.error('Failed to get answer');
      }

      _scrollToBottom();
    } catch (e) {
      debugPrint('API Error: $e');
      CustomSnackBar.error('Failed to get advice');
    } finally {
      isLoading.value = false;
    }
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void onClose() {
    inputController.dispose();
    scrollController.dispose();
    super.onClose();
  }
}
