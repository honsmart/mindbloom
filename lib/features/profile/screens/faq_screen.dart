import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  static const _faqs = [
    _Faq(
      question: 'What is MindBloom?',
      answer:
          'MindBloom is a mental wellness app designed to help teens and young adults track their mood, improve sleep, practice self-care, and connect with an AI companion called Bloomer for emotional support.',
    ),
    _Faq(
      question: 'Who is Bloomer?',
      answer:
          'Bloomer is your AI mental wellness companion. You can chat with Bloomer anytime about how you feel. Bloomer is trained to be compassionate, non-judgmental, and helpful — but always recommends professional help for serious concerns.',
    ),
    _Faq(
      question: 'Is my data private?',
      answer:
          'Yes. Your mood logs, diary entries, and chat history are stored securely on your device. We do not share your personal data with third parties without your consent.',
    ),
    _Faq(
      question: 'How does the mood check-in work?',
      answer:
          'The mood check-in asks you 5 quick questions about your general mood, sleep, anxiety, and energy levels. Your answers are used to calculate a wellness score and build your diary.',
    ),
    _Faq(
      question: 'What is the Health Score?',
      answer:
          'Your Health Score is a 0-100 wellness metric calculated from your mood check-in answers and sleep logs. A higher score means better overall wellbeing.',
    ),
    _Faq(
      question: 'Can I use MindBloom offline?',
      answer:
          'Most features work offline. The Bloomer AI chat requires an internet connection to generate responses.',
    ),
    _Faq(
      question: 'How do I reset my access code?',
      answer:
          'Go to Profile → Access Code and set a new 4-digit code. If you forget your code, you can sign out and sign back in to reset it.',
    ),
    _Faq(
      question: 'Is MindBloom a replacement for therapy?',
      answer:
          'No. MindBloom is a self-care and wellness tool, not a substitute for professional mental health care. If you are struggling, please reach out to a licensed therapist or counselor.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.primary),
        title: Text('FAQ', style: AppTextStyles.h3),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: _faqs.length,
        itemBuilder: (_, i) => _FaqCard(faq: _faqs[i]),
      ),
    );
  }
}

class _Faq {
  final String question;
  final String answer;
  const _Faq({required this.question, required this.answer});
}

class _FaqCard extends StatefulWidget {
  final _Faq faq;
  const _FaqCard({required this.faq});

  @override
  State<_FaqCard> createState() => _FaqCardState();
}

class _FaqCardState extends State<_FaqCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _expanded ? AppColors.primary.withOpacity(0.4) : Colors.transparent,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    widget.faq.question,
                    style: AppTextStyles.body1
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
                Icon(
                  _expanded ? Icons.remove : Icons.add,
                  color: AppColors.primary,
                ),
              ],
            ),
            if (_expanded) ...[
              const SizedBox(height: 12),
              Text(
                widget.faq.answer,
                style: AppTextStyles.body2
                    .copyWith(color: AppColors.textGrey, height: 1.6),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
