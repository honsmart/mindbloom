enum MessageRole { user, assistant }

class ChatMessage {
  final String id;
  final String content;
  final MessageRole role;
  final DateTime timestamp;
  final bool isLoading;

  const ChatMessage({
    required this.id,
    required this.content,
    required this.role,
    required this.timestamp,
    this.isLoading = false,
  });

  bool get isUser => role == MessageRole.user;
  bool get isAssistant => role == MessageRole.assistant;

  ChatMessage copyWith({
    String? content,
    bool? isLoading,
  }) {
    return ChatMessage(
      id: id,
      content: content ?? this.content,
      role: role,
      timestamp: timestamp,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  Map<String, dynamic> toApiJson() => {
        'role': role == MessageRole.user ? 'user' : 'assistant',
        'content': content,
      };

  Map<String, dynamic> toJson() => {
        'id': id,
        'content': content,
        'role': role.name,
        'timestamp': timestamp.toIso8601String(),
      };

  factory ChatMessage.fromJson(Map<String, dynamic> json) => ChatMessage(
        id: json['id'] ?? '',
        content: json['content'] ?? '',
        role: json['role'] == 'user' ? MessageRole.user : MessageRole.assistant,
        timestamp: DateTime.parse(json['timestamp']),
      );

  factory ChatMessage.loading() => ChatMessage(
        id: 'loading',
        content: '',
        role: MessageRole.assistant,
        timestamp: DateTime.now(),
        isLoading: true,
      );
}
