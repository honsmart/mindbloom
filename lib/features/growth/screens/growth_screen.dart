import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../mood/providers/mood_provider.dart';
import '../providers/growth_provider.dart';

class GrowthScreen extends StatelessWidget {
  const GrowthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text('Growth', style: AppTextStyles.h3)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Health score card
            Consumer<GrowthProvider>(
              builder: (_, growth, __) => GestureDetector(
                onTap: () => context.push('${AppRoutes.main}/health-score'),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.navy,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Health Score',
                              style: AppTextStyles.body1
                                  .copyWith(color: Colors.white70),
                            ),
                            Text(
                              '${growth.healthScore.toInt()}',
                              style: AppTextStyles.h1.copyWith(
                                  color: Colors.white,
                                  fontStyle: FontStyle.normal,
                                  fontSize: 48),
                            ),
                            Text(
                              'out of 100',
                              style: AppTextStyles.body2
                                  .copyWith(color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                      _ScoreRing(score: growth.healthScore),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Mood trend
            Consumer<MoodProvider>(
              builder: (_, mood, __) => Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Mood Trend', style: AppTextStyles.h3),
                    const SizedBox(height: 16),
                    _MoodBarChart(entries: mood.recentEntries(count: 7)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Quick stats row
            Row(
              children: [
                Expanded(
                  child: _StatCard(
                    label: 'Sleep',
                    icon: Icons.bedtime_outlined,
                    color: AppColors.navy,
                    onTap: () => context.push('${AppRoutes.main}/sleep'),
                    child: Consumer<GrowthProvider>(
                      builder: (_, g, __) => Text(
                        '${g.avgSleepHours.toStringAsFixed(1)}h',
                        style: AppTextStyles.h2.copyWith(
                            color: Colors.white,
                            fontStyle: FontStyle.normal),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _StatCard(
                    label: 'Mood Avg',
                    icon: Icons.emoji_emotions_outlined,
                    color: AppColors.primary,
                    onTap: () {},
                    child: Consumer<MoodProvider>(
                      builder: (_, m, __) => Text(
                        '${m.averageScore().toInt()}',
                        style: AppTextStyles.h2.copyWith(
                            color: Colors.white,
                            fontStyle: FontStyle.normal),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final Widget child;

  const _StatCard({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(height: 8),
            child,
            Text(label,
                style: AppTextStyles.body2.copyWith(color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}

class _ScoreRing extends StatelessWidget {
  final double score;
  const _ScoreRing({required this.score});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      height: 80,
      child: CustomPaint(
        painter: _RingPainter(score / 100),
        child: Center(
          child: Text(
            '${score.toInt()}',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 20,
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  _RingPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 6;

    final bg = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke;

    final fg = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bg);
    final sweepAngle = 2 * 3.14159 * progress;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -3.14159 / 2,
      sweepAngle,
      false,
      fg,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress;
}

class _MoodBarChart extends StatelessWidget {
  final List entries;
  const _MoodBarChart({required this.entries});

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return Center(
        child: Text('No data yet',
            style: AppTextStyles.body2.copyWith(color: AppColors.textGrey)),
      );
    }

    return SizedBox(
      height: 130,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: entries.reversed.map((e) {
          final maxH = 95.0;
          final height = (e.overallScore / 100) * maxH;
          final moodColor = e.overallScore >= 70
              ? AppColors.moodGreat
              : e.overallScore >= 50
                  ? AppColors.moodOkay
                  : AppColors.moodBad;
          return Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                '${e.overallScore}',
                style: AppTextStyles.caption.copyWith(
                    fontSize: 9, color: AppColors.textGrey),
              ),
              const SizedBox(height: 2),
              Container(
                width: 32,
                height: height.clamp(8, maxH),
                decoration: BoxDecoration(
                  color: moodColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _dayAbbr(e.date.weekday),
                style: AppTextStyles.caption
                    .copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  String _dayAbbr(int weekday) {
    const d = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    return d[(weekday - 1) % 7];
  }
}
