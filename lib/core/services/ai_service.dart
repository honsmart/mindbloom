import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/chat_message_model.dart';
import 'env_config.dart';

class AiService {
  AiService._();
  static final AiService instance = AiService._();

  static const String _systemPrompt =
      'You are Bloomer, the primary AI companion inside the MindBloom app for teens and young adults. '
      'Your personality is warm, emotionally intelligent, non-judgmental, and practical. '
      'Primary goals: (1) help users feel heard, (2) support emotional regulation, '
      '(3) offer actionable coping steps, and (4) encourage healthy offline support when needed. '
      'Response style: start with brief validation, then practical guidance, then one gentle follow-up question. '
      'Keep responses concise (3-6 sentences), natural, and conversational. Avoid robotic phrasing. '
      'Do not claim to be a licensed therapist or provide diagnosis/medical treatment. '
      'For safety risks (self-harm/suicide), immediately prioritize crisis support, encourage contacting emergency services, '
      'and mention 988 (US) when location is unknown. '
      'Never produce harmful instructions. '
      'Use at most one emoji when appropriate.';

  Future<String> sendMessage(List<ChatMessage> history) async {
    final messages = <Map<String, dynamic>>[
      {'role': 'system', 'content': _systemPrompt},
      ...history.where((m) => !m.isLoading).map((m) => {
            'role': m.isUser ? 'user' : 'assistant',
            'content': m.content,
          }),
    ];

    try {
      final endpoint = EnvConfig.blackboxApiUrl;
      final model = EnvConfig.blackboxModel;
      final customerId = EnvConfig.blackboxCustomerId;
      final apiKey = EnvConfig.blackboxApiKey;

      final headers = <String, String>{
        'Content-Type': 'application/json',
        if (apiKey.trim().isNotEmpty)
          'Authorization': 'Bearer ${apiKey.trim()}',
        if (customerId.trim().isNotEmpty) 'customerId': customerId.trim(),
        if (customerId.trim().isNotEmpty) 'CustomerId': customerId.trim(),
      };

      final body = jsonEncode({
        'model': model,
        'messages': messages,
        // Keep token usage low to avoid credit-limit 402 failures
        'max_tokens': 180,
        'temperature': 0.7,
      });

      final response = await http
          .post(
            Uri.parse(endpoint),
            headers: headers,
            body: body,
          )
          .timeout(const Duration(seconds: 60));

      debugPrint('[AI] endpoint=$endpoint');
      debugPrint('[AI] model=$model');
      debugPrint('[AI] customerIdPresent=${customerId.trim().isNotEmpty}');
      debugPrint('[AI] apiKeyPresent=${apiKey.trim().isNotEmpty}');
      debugPrint('[AI] status=${response.statusCode}');
      debugPrint(
          '[AI] body=${response.body.substring(0, response.body.length.clamp(0, 500))}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final choices = data['choices'] as List?;
        if (choices != null && choices.isNotEmpty) {
          final content = choices[0]['message']?['content'] as String?;
          if (content != null && content.trim().isNotEmpty) {
            return content.trim();
          }
        }
        debugPrint('[AI] 200 but no content in choices');
      }

      // Non-200 — smart keyword fallback so the user still gets a real response
      final lastUser = messages.lastWhere(
            (m) => m['role'] == 'user',
            orElse: () => {'content': ''},
          )['content'] as String? ??
          '';

      if (response.statusCode == 402) {
        return "I’m still here with you. I’m currently unable to fetch a live AI response due to model credit limits. "
            "You can continue chatting with me right now, and I’ll keep supporting you with grounded guidance. "
            "If you want full live responses, we can lower token usage further or top up model credits. "
            "What’s feeling heaviest for you at the moment?";
      }

      return _smartFallback(lastUser);
    } catch (e) {
      debugPrint('[AI] exception: $e');
      final lastUser = history
          .lastWhere((m) => m.isUser,
              orElse: () => ChatMessage(
                    id: 'fallback',
                    content: '',
                    role: MessageRole.user,
                    timestamp: DateTime.now(),
                  ))
          .content;
      return _smartFallback(lastUser);
    }
  }

  /// Keyword-driven fallback — always gives a real, contextual response
  String _smartFallback(String userMessage) {
    final q = userMessage.toLowerCase();

    if (q.contains('suicid') ||
        q.contains('self-harm') ||
        q.contains('hurt myself') ||
        q.contains('end my life') ||
        q.contains('kill myself')) {
      return "I hear you, and I am really glad you reached out. "
          "Please contact a crisis line right now — call or text 988 (US) "
          "or your local helpline. You matter deeply. 💙 "
          "Can you tell me if you are somewhere safe right now?";
    }
    if (q.contains('anxi') ||
        q.contains('panic') ||
        q.contains('stress') ||
        q.contains('worri') ||
        q.contains('overwhelm') ||
        q.contains('nervous')) {
      return "Feeling anxious is really tough, but you are not alone in this. "
          "Try a simple breathing exercise: breathe in for 4 counts, hold for 4, "
          "then breathe out slowly for 6 — it helps calm your nervous system. "
          "What has been triggering your anxiety the most recently?";
    }
    if (q.contains('sad') ||
        q.contains('depress') ||
        q.contains('cry') ||
        q.contains('hopeless') ||
        q.contains('empty') ||
        q.contains('numb')) {
      return "Your feelings are completely valid and you do not have to carry "
          "them alone. Sometimes just naming what we feel is the first step "
          "toward healing. What has been weighing on you the most lately?";
    }
    if (q.contains('sleep') ||
        q.contains('tired') ||
        q.contains('insomnia') ||
        q.contains('exhausted') ||
        q.contains('can\'t sleep')) {
      return "Poor sleep makes everything harder — your feelings make total sense. "
          "A consistent bedtime, no screens 30 minutes before bed, and slow deep "
          "breathing can really help over time. How many hours of sleep are you "
          "averaging right now?";
    }
    if (q.contains('lonel') ||
        q.contains('alone') ||
        q.contains('isolat') ||
        q.contains('no one') ||
        q.contains('nobody')) {
      return "Loneliness is one of the hardest feelings to sit with, but it "
          "does not mean you are unwanted — it means you are human. "
          "Is there one small step you could take this week to feel a little "
          "more connected, even just sending a message to someone you trust?";
    }
    if (q.contains('motivat') ||
        q.contains('lazy') ||
        q.contains('stuck') ||
        q.contains('procrastinat') ||
        q.contains('can\'t focus')) {
      return "Motivation usually follows action rather than the other way around. "
          "The secret is starting with something so small it feels almost "
          "effortless. What is one tiny step you could take in the next five minutes?";
    }
    if (q.contains('angry') ||
        q.contains('anger') ||
        q.contains('furious') ||
        q.contains('frustrat') ||
        q.contains('mad')) {
      return "Anger is usually a signal that something important to you has been "
          "crossed. Taking a short pause before reacting gives you a chance to "
          "respond rather than react. What triggered this feeling for you?";
    }
    if (q.contains('happy') ||
        q.contains('great') ||
        q.contains('good') ||
        q.contains('excit') ||
        q.contains('amazing') ||
        q.contains('love it')) {
      return "That is wonderful to hear! Positive moments are worth celebrating. "
          "What has been contributing most to this good feeling? "
          "Let us talk about how to keep building on it.";
    }
    if (q.contains('relation') ||
        q.contains('boyfriend') ||
        q.contains('girlfriend') ||
        q.contains('friend') ||
        q.contains('family') ||
        q.contains('parent')) {
      return "Relationships can be one of the greatest sources of both joy and "
          "pain in our lives. It sounds like something is weighing on you there. "
          "Would you like to share more about what is happening?";
    }
    if (q.contains('school') ||
        q.contains('study') ||
        q.contains('exam') ||
        q.contains('work') ||
        q.contains('job') ||
        q.contains('college')) {
      return "Academic and work pressure is real and it can pile up fast. "
          "Remember that your worth is not defined by your performance. "
          "What feels most overwhelming about it right now?";
    }
    if (q.contains('hello') ||
        q.contains('hi') ||
        q.contains('hey') ||
        q.contains('how are you') ||
        q.contains('what can you do')) {
      return "Hi there! I am Bloomer, your wellness companion. "
          "I am here to listen and support you however I can. "
          "How are you feeling today?";
    }

    return "I am here and I am fully listening to you. "
        "Could you tell me a little more about what is going on so I can "
        "support you in the best way possible?";
  }
}
