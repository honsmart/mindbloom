import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class SelfCareScreen extends StatelessWidget {
  const SelfCareScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back arrow
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Main heading ──
                    Text(
                      'Self-Care Tips for\nChildren and Teens',
                      style: AppTextStyles.h2.copyWith(fontSize: 20),
                    ),
                    const SizedBox(height: 16),

                    // ── Intro body ──
                    _body(
                      'Self-care entails activities that enable children and '
                      'teenagers to minimize anxiety and depression. It is essential '
                      'they practice self-care as it improves mood, energy, and '
                      'mental health.',
                    ),
                    const SizedBox(height: 12),
                    _body(
                      'Modern-day children and teenagers are more depressed, '
                      'anxious, and lonely than adults. It isn\'t uncommon for them '
                      'to neglect their self-care. Yet, self-care for them is more '
                      'necessary than ever.',
                    ),
                    const SizedBox(height: 28),

                    // ── Section 2 ──
                    _heading('Importance of\nSelf-Care'),
                    const SizedBox(height: 14),
                    _body(
                      'Self-care is essential for you so as to face insecurities, '
                      'academic pressure, and the general desire to fit in. Through '
                      'self-care, you can relieve some of the stress you experience '
                      'in school and with friends.',
                    ),
                    const SizedBox(height: 12),
                    _body(
                      'By practicing self-care, you can better manage mental health '
                      'concerns and improve your physical health.',
                    ),
                    const SizedBox(height: 28),

                    // ── Section 3 ──
                    _heading('Express your emotions'),
                    const SizedBox(height: 14),
                    _body(
                      'Children and Teenagers need a safe place to express '
                      'themselves and feel confident that they won\'t be received '
                      'with judgement. Start by using Feelings Chat to help you '
                      'identify your emotion.',
                    ),
                    const SizedBox(height: 6),
                    _body(
                      'Labelling emotion can lead to a tangible solution by '
                      'understanding why they feel certain way.',
                    ),
                    const SizedBox(height: 28),

                    // ── Section 4 ──
                    _heading('Tips for Daily Self-Care'),
                    const SizedBox(height: 14),
                    ..._tips.map((tip) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                margin: const EdgeInsets.only(top: 6, right: 10),
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Expanded(child: _body(tip)),
                            ],
                          ),
                        )),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _heading(String text) {
    return Text(
      text,
      style: AppTextStyles.h3.copyWith(
        color: AppColors.primary,
        fontWeight: FontWeight.w700,
      ),
    );
  }

  static Widget _body(String text) {
    return Text(
      text,
      style: AppTextStyles.body2.copyWith(
        color: AppColors.textDark,
        height: 1.6,
      ),
    );
  }

  static const List<String> _tips = [
    'Get enough sleep — aim for 8-10 hours per night.',
    'Eat balanced meals and drink plenty of water.',
    'Exercise for at least 30 minutes most days.',
    'Spend time outdoors and away from screens.',
    'Practice mindfulness or deep breathing for 5 minutes daily.',
    'Talk to a trusted friend, family member, or counselor.',
    'Set boundaries and say no when you feel overwhelmed.',
    'Do something creative that brings you joy every week.',
  ];
}
