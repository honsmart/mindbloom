import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/models/mood_model.dart';
import '../../../core/router/app_router.dart';
import '../providers/mood_provider.dart';

class MoodReasonScreen extends StatefulWidget {
  final List<int> moodAnswers;
  const MoodReasonScreen({super.key, required this.moodAnswers});

  @override
  State<MoodReasonScreen> createState() => _MoodReasonScreenState();
}

class _MoodReasonScreenState extends State<MoodReasonScreen> {
  final Set<String> _selectedTags = {};
  final TextEditingController _commentCtrl = TextEditingController();

  static const List<String> _activities = [
    'Friends', 'Family', 'Reading', 'Sleep', 'Weather', 'Sickness',
  ];

  static const List<String> _otherFactors = [
    'Medication', 'Diet', 'Depression', 'High activities',
    'Period', 'Anxiety', 'Stress', 'Low activities', 'Body pain',
  ];

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final answers = widget.moodAnswers;
    final entry = MoodEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: DateTime.now(),
      generalMood: answers.isNotEmpty ? answers[0] : 2,
      currentMood: answers.length > 1 ? answers[1] : 2,
      sleepQuality: answers.length > 2 ? answers[2] : 2,
      interestLevel: answers.length > 3 ? answers[3] : 2,
      anxietyLevel: answers.length > 4 ? answers[4] : 2,
      selectedTags: _selectedTags.toList(),
      comment: _commentCtrl.text.trim(),
    );

    await context.read<MoodProvider>().saveEntry(entry);
    if (mounted) _showSuccess(entry);
  }

  void _showSuccess(MoodEntry entry) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(entry.moodEmoji, style: const TextStyle(fontSize: 60)),
              const SizedBox(height: 16),
              Text('Mood Logged!', style: AppTextStyles.h3),
              const SizedBox(height: 8),
              Text(
                'You are feeling ${entry.moodLabel} today.',
                textAlign: TextAlign.center,
                style: AppTextStyles.body2.copyWith(color: AppColors.textGrey),
              ),
              const SizedBox(height: 8),
              Text(
                'Score: ${entry.overallScore}/100',
                style: AppTextStyles.body1.copyWith(
                    color: AppColors.primary, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  context.go(AppRoutes.main);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30)),
                ),
                child: Text('Back to Home', style: AppTextStyles.button),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _chipGroup(String title, List<String> tags) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title,
            style: AppTextStyles.body1
                .copyWith(color: AppColors.textDark, fontWeight: FontWeight.w500)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: tags.map((tag) {
            final selected = _selectedTags.contains(tag);
            return GestureDetector(
              onTap: () => setState(() {
                selected ? _selectedTags.remove(tag) : _selectedTags.add(tag);
              }),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: selected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: selected ? AppColors.primary : const Color(0xFFDDDDDD),
                  ),
                ),
                child: Text(
                  tag,
                  style: AppTextStyles.caption.copyWith(
                    color: selected ? Colors.white : AppColors.textDark,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Back arrow ──
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 0),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                onPressed: () => context.pop(),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Title ──
                    Center(
                      child: Text(
                        'Why  do you feel\nthat way?',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.h2.copyWith(fontSize: 22),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // ── Activities ──
                    _chipGroup('Activities', _activities),
                    const SizedBox(height: 24),

                    // ── Other factors ──
                    _chipGroup('Other factors', _otherFactors),
                    const SizedBox(height: 24),

                    // ── Comment box ──
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF7B9BB5).withOpacity(0.18),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: TextField(
                        controller: _commentCtrl,
                        maxLines: 5,
                        style: AppTextStyles.body2
                            .copyWith(color: AppColors.textDark),
                        decoration: InputDecoration(
                          hintText: 'Comment your emotion....',
                          hintStyle: AppTextStyles.body2
                              .copyWith(color: AppColors.textGrey),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.all(16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // ── Add Mood button ──
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _save,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          elevation: 0,
                        ),
                        child: Text('Add Mood', style: AppTextStyles.button),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
