import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../backend/utils/custom_snackbar.dart';

class HelpSupportController extends GetxController {
  final activeTab = 'faq'.obs;
  final subjectController = TextEditingController();
  final messageController = TextEditingController();

  void changeTab(String tab) {
    activeTab.value = tab;
  }

  void handleSendMessage() {
    if (subjectController.text.trim().isEmpty) {
      CustomSnackBar.error('Please enter a subject');
      return;
    }

    if (messageController.text.trim().isEmpty) {
      CustomSnackBar.error('Please enter your message');
      return;
    }

    // In a real app, this would call an API
    CustomSnackBar.success('Message sent successfully');
    subjectController.clear();
    messageController.clear();
  }

  Future<void> handleCall() async {
    final Uri url = Uri.parse('tel:+97444123456');
    if (!await launchUrl(url)) {
      CustomSnackBar.error('Could not open phone app');
    }
  }

  Future<void> handleEmail() async {
    final Uri url = Uri.parse('mailto:support@qclub.qa');
    if (!await launchUrl(url)) {
      CustomSnackBar.error('Could not open email app');
    }
  }

  Future<void> handleWhatsapp() async {
    final Uri url = Uri.parse('https://wa.me/97444123456');
    if (!await launchUrl(url)) {
      CustomSnackBar.error('Could not open WhatsApp');
    }
  }
}
