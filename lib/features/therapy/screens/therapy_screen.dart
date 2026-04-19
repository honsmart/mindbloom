import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';

class TherapyScreen extends StatelessWidget {
  const TherapyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text('Therapy', style: AppTextStyles.h3)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your wellness toolkit',
              style: AppTextStyles.body2.copyWith(color: AppColors.textGrey),
            ),
            const SizedBox(height: 20),

            // Premium banner
            GestureDetector(
              onTap: () => context.push('${AppRoutes.main}/premium'),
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
                            'Unlock Premium',
                            style: AppTextStyles.h3
                                .copyWith(color: Colors.white),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Get full access to all therapy tools',
                            style: AppTextStyles.body2
                                .copyWith(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.star, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            Text('Activities', style: AppTextStyles.h3),
            const SizedBox(height: 16),

            // Grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 1.1,
              children: [
                _TherapyCard(
                  title: 'Workout',
                  icon: Icons.fitness_center,
                  color: const Color(0xFFE74C3C),
                  onTap: () => context.push('${AppRoutes.main}/workout'),
                ),
                _TherapyCard(
                  title: 'Self Care',
                  icon: Icons.spa_outlined,
                  color: AppColors.primary,
                  onTap: () => context.push('${AppRoutes.main}/self-care'),
                ),
                _TherapyCard(
                  title: 'Meditation',
                  icon: Icons.self_improvement,
                  color: AppColors.navy,
                  onTap: () => context.push(
                      '${AppRoutes.main}/coming-soon',
                      extra: 'Meditation'),
                ),
                _TherapyCard(
                  title: 'Breathing',
                  icon: Icons.air,
                  color: const Color(0xFF27AE60),
                  onTap: () => context.push(
                      '${AppRoutes.main}/coming-soon',
                      extra: 'Breathing exercises'),
                ),
                _TherapyCard(
                  title: 'Journal',
                  icon: Icons.edit_note,
                  color: const Color(0xFF8E44AD),
                  onTap: () => context.push(
                      '${AppRoutes.main}/coming-soon',
                      extra: 'Guided journaling'),
                ),
                _TherapyCard(
                  title: 'Gratitude',
                  icon: Icons.favorite_outlined,
                  color: const Color(0xFFE67E22),
                  onTap: () => context.push(
                      '${AppRoutes.main}/coming-soon',
                      extra: 'Gratitude practice'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            Text('Guided Sessions', style: AppTextStyles.h3),
            const SizedBox(height: 16),

            ..._sessions.map((s) => _SessionCard(
                  session: s,
                  onTap: () => context.push(
                      '${AppRoutes.main}/coming-soon',
                      extra: s.title),
                )),
          ],
        ),
      ),
    );
  }
}

const _sessions = [
  _Session(
    title: '5-min Breathing Exercise',
    subtitle: 'Calm your nervous system',
    duration: '5 min',
    icon: Icons.air,
    color: Color(0xFF27AE60),
  ),
  _Session(
    title: 'Body Scan Meditation',
    subtitle: 'Release tension and stress',
    duration: '10 min',
    icon: Icons.self_improvement,
    color: Color(0xFF1A237E),
  ),
  _Session(
    title: 'Gratitude Practice',
    subtitle: 'Shift your perspective',
    duration: '7 min',
    icon: Icons.favorite,
    color: Color(0xFFE91E8C),
  ),
];

class _Session {
  final String title;
  final String subtitle;
  final String duration;
  final IconData icon;
  final Color color;
  const _Session({
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.icon,
    required this.color,
  });
}

class _TherapyCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _TherapyCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyles.body1
                  .copyWith(color: Colors.white, fontWeight: FontWeight.w700),
            ),
            const Spacer(),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: Colors.white, size: 26),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final _Session session;
  final VoidCallback? onTap;
  const _SessionCard({required this.session, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: session.color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(session.icon, color: session.color, size: 28),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(session.title,
                      style: AppTextStyles.body1
                          .copyWith(fontWeight: FontWeight.w600)),
                  Text(session.subtitle,
                      style: AppTextStyles.body2
                          .copyWith(color: AppColors.textGrey)),
                ],
              ),
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: session.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(session.duration,
                  style: AppTextStyles.caption.copyWith(
                      color: session.color, fontWeight: FontWeight.w600)),
            ),
          ],
        ),
      ),
    );
  }
}
