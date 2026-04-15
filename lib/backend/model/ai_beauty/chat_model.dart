import 'package:intl/intl.dart';

class ChatMessage {
  final String id;
  final String content;
  final String role; // 'user', 'assistant', 'system'
  final DateTime timestamp;
  final bool isArabic;

  ChatMessage({
    required this.id,
    required this.content,
    required this.role,
    required this.timestamp,
    this.isArabic = false,
  });

  String get formattedTime => DateFormat('h:mm a').format(timestamp);

  bool get isUser => role == 'user';
  bool get isAssistant => role == 'assistant';
}
