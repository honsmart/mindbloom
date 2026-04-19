import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../providers/mood_provider.dart';

class MoodCheckinScreen extends StatefulWidget {
  const MoodCheckinScreen({super.key});

  @override
  State<MoodCheckinScreen> createState() => _MoodCheckinScreenState();
}

class _MoodCheckinScreenState extends State<MoodCheckinScreen> {
  int _step = 0;
  final List<int> _answers = [];

  static const List<_MoodQuestion> _questions = [
    _MoodQuestion(
      label: 'How would you describe your general state of mind today?',
      options: ['Very well', 'Fairly well', 'Kind of', 'Poor', 'Bad'],
      emojis: ['😄', '🙂', '😐', '😕', '😢'],
    ),
    _MoodQuestion(
      label: 'How is your mood today?',
      options: ['Very well', 'Fairly well', 'Kind of', 'Poor', 'Bad'],
      emojis: ['😄', '🙂', '😐', '😕', '😢'],
    ),
    _MoodQuestion(
      label: 'Did you have a restful night?',
      options: ['Very well', 'Fairly well', 'Kind of', 'Poor', 'Bad'],
      emojis: ['😄', '🙂', '😐', '😕', '😢'],
    ),
    _MoodQuestion(
      label: 'How often have you felt a lack of interest or pleasure in things you usually enjoy?',
      options: ['Not at all', 'Rarely', 'Sometimes', 'Often', 'Constantly'],
      emojis: ['😄', '🙂', '😐', '😕', '😠'],
    ),
    _MoodQuestion(
      label: 'How often have you been feeling anxious or uneasy?',
      options: ['Not at all', 'Rarely', 'Sometimes', 'Often', 'Constantly'],
      emojis: ['😄', '🙂', '😐', '😕', '😠'],
    ),
  ];

  void _selectOption(int optionIndex) {
    setState(() {
      if (_answers.length <= _step) {
        _answers.add(optionIndex);
      } else {
        _answers[_step] = optionIndex;
      }
    });
  }

  void _next() {
    if (_answers.length <= _step) return;
    if (_step < _questions.length - 1) {
      setState(() => _step++);
    } else {
      context.read<MoodProvider>().setPendingAnswers(List.from(_answers));
      context.push('${AppRoutes.main}/mood-reason', extra: List.from(_answers));
    }
  }

  void _prev() {
    if (_step > 0) setState(() => _step--);
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_step];
    final selectedIndex = _answers.length > _step ? _answers[_step] : -1;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Top bar ──
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 0),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                    onPressed: _step == 0 ? () => context.pop() : _prev,
                  ),
                  Expanded(
                    child: Text(
                      'How do you feel today?',
                      style: AppTextStyles.h2.copyWith(fontSize: 20),
                    ),
                  ),
                ],
              ),
            ),

            // ── Underline ──
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Divider(color: AppColors.primary, thickness: 1.5, height: 8),
            ),

            // ── Progress counter ──
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Center(
                child: Text(
                  '${_step + 1}/${_questions.length}',
                  style: AppTextStyles.body2.copyWith(color: AppColors.textGrey),
                ),
              ),
            ),

            // ── Pink question card ──
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Question text
                      Text(
                        q.label,
                        style: AppTextStyles.body1.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Options
                      ...List.generate(q.options.length, (i) {
                        final isSelected = selectedIndex == i;
                        return GestureDetector(
                          onTap: () => _selectOption(i),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 13),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              children: [
                                Text(q.emojis[i],
                                    style: const TextStyle(fontSize: 20)),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    q.options[i],
                                    style: AppTextStyles.body1.copyWith(
                                      color: AppColors.textDark,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isSelected
                                          ? AppColors.primary
                                          : const Color(0xFFCCCCCC),
                                      width: 2,
                                    ),
                                    color: isSelected
                                        ? AppColors.primary
                                        : Colors.transparent,
                                  ),
                                  child: isSelected
                                      ? const Icon(Icons.check,
                                          color: Colors.white, size: 12)
                                      : null,
                                ),
                              ],
                            ),
                          ),
                        );
                      }),

                      const Spacer(),

                      // Next button inside the card
                      if (selectedIndex >= 0)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _next,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.primary,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              elevation: 0,
                            ),
                            child: Text(
                              _step == _questions.length - 1
                                  ? 'Continue'
                                  : 'Next',
                              style: AppTextStyles.button
                                  .copyWith(color: AppColors.primary),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MoodQuestion {
  final String label;
  final List<String> options;
  final List<String> emojis;
  const _MoodQuestion(
      {required this.label, required this.options, required this.emojis});
}
