import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../mood/providers/mood_provider.dart';
import '../providers/growth_provider.dart';

class HealthScoreScreen extends StatelessWidget {
  const HealthScoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.primary),
        title: Text('Health Score', style: AppTextStyles.h3),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Consumer2<GrowthProvider, MoodProvider>(
              builder: (_, growth, mood, __) {
                final score = growth.healthScore;
                final moodAvg = mood.averageScore();

                return Column(
                  children: [
                    // Big score circle
                    Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.navy,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.navy.withOpacity(0.3),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${score.toInt()}',
                              style: AppTextStyles.h1.copyWith(
                                color: Colors.white,
                                fontStyle: FontStyle.normal,
                                fontSize: 64,
                              ),
                            ),
                            Text(
                              'out of 100',
                              style: AppTextStyles.body2
                                  .copyWith(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Score breakdown
                    _ScoreRow(
                      label: 'Sleep Quality',
                      score: growth.avgSleepHours / 9.0,
                      color: AppColors.navy,
                    ),
                    const SizedBox(height: 12),
                    _ScoreRow(
                      label: 'Mood Average',
                      score: moodAvg / 100,
                      color: AppColors.primary,
                    ),
                    const SizedBox(height: 12),
                    _ScoreRow(
                      label: 'Overall Wellness',
                      score: score / 100,
                      color: AppColors.success,
                    ),
                    const SizedBox(height: 32),

                    // Insight card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Insight', style: AppTextStyles.h3),
                          const SizedBox(height: 8),
                          Text(
                            _getInsight(score.toInt()),
                            style: AppTextStyles.body2
                                .copyWith(color: AppColors.textGrey),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  String _getInsight(int score) {
    if (score >= 80) {
      return 'Excellent! You are doing a fantastic job taking care of your mental and physical health. Keep up the great work!';
    } else if (score >= 60) {
      return 'Good progress! You are on the right track. Try to get consistent sleep and check in with your mood daily.';
    } else if (score >= 40) {
      return 'There is room for improvement. Focus on getting 7-9 hours of sleep and doing a mood check-in every day.';
    } else {
      return 'Let\'s work on building healthier habits together. Start small — log your mood today and try a 5-minute breathing exercise.';
    }
  }
}

class _ScoreRow extends StatelessWidget {
  final String label;
  final double score; // 0.0 to 1.0
  final Color color;

  const _ScoreRow({
    required this.label,
    required this.score,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppTextStyles.body1),
            Text(
              '${(score * 100).clamp(0, 100).toInt()}%',
              style: AppTextStyles.body1.copyWith(
                  color: color, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: score.clamp(0, 1),
            minHeight: 8,
            backgroundColor: color.withOpacity(0.15),
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
    );
  }
}
