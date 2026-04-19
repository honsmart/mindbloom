import 'package:flutter/foundation.dart';
import '../../../core/models/chat_message_model.dart';
import '../../../core/services/ai_service.dart';
import '../../../core/services/storage_service.dart';

class ChatProvider extends ChangeNotifier {
  List<ChatMessage> _messages = [];
  bool _isSending = false;

  List<ChatMessage> get messages => _messages;
  bool get isSending => _isSending;
  bool get hasMessages => _messages.isNotEmpty;

  ChatProvider() {
    _load();
  }

  void _load() {
    _messages = StorageService.instance.getChatHistory();
    if (_messages.isEmpty) {
      _messages = [
        ChatMessage(
          id: 'welcome',
          content:
              "Hi there! I'm Bloomer 🌸, your AI wellness companion. I'm here to listen, support, and help you on your mental wellness journey. How are you feeling today?",
          role: MessageRole.assistant,
          timestamp: DateTime.now(),
        ),
      ];
    }
    notifyListeners();
  }

  Future<void> sendMessage(String text) async {
    if (text.trim().isEmpty || _isSending) return;

    final userMsg = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: text.trim(),
      role: MessageRole.user,
      timestamp: DateTime.now(),
    );
    _messages.add(userMsg);

    // Add loading indicator
    final loadingMsg = ChatMessage.loading();
    _messages.add(loadingMsg);

    _isSending = true;
    notifyListeners();

    try {
      // Send full conversation (excluding loading)
      final response = await AiService.instance.sendMessage(
        _messages.where((m) => !m.isLoading).toList(),
      );

      // Replace loading with real response
      _messages.removeWhere((m) => m.isLoading);
      _messages.add(ChatMessage(
        id: '${DateTime.now().millisecondsSinceEpoch}_ai',
        content: response,
        role: MessageRole.assistant,
        timestamp: DateTime.now(),
      ));
    } catch (_) {
      _messages.removeWhere((m) => m.isLoading);
      _messages.add(ChatMessage(
        id: '${DateTime.now().millisecondsSinceEpoch}_err',
        content: "I'm here for you. Let's continue when you're ready.",
        role: MessageRole.assistant,
        timestamp: DateTime.now(),
      ));
    } finally {
      _isSending = false;
      notifyListeners();
      await StorageService.instance.saveChatHistory(_messages);
    }
  }

  Future<void> clearHistory() async {
    await StorageService.instance.clearChatHistory();
    _messages = [];
    _load();
    notifyListeners();
  }
}
