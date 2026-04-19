import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.primary),
        title: Text('About', style: AppTextStyles.h3),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 24),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Center(
                child: Icon(Icons.spa, color: Colors.white, size: 54),
              ),
            ),
            const SizedBox(height: 20),
            Text('MINDBLOOM', style: AppTextStyles.appName),
            const SizedBox(height: 4),
            Text(
              'Version 1.0.0',
              style: AppTextStyles.body2.copyWith(color: AppColors.textGrey),
            ),
            const SizedBox(height: 8),
            Text(
              'Embrace Your Better Self',
              style: AppTextStyles.body1
                  .copyWith(color: AppColors.primary, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 32),
            _InfoCard(
              title: 'Our Mission',
              content:
                  'MindBloom is built to make mental wellness accessible and stigma-free for teens and young adults. We believe everyone deserves tools to understand and improve their emotional wellbeing.',
            ),
            const SizedBox(height: 16),
            _InfoCard(
              title: 'Our Team',
              content:
                  'MindBloom is developed by a passionate team of mental health advocates, designers, and engineers dedicated to positive impact technology.',
            ),
            const SizedBox(height: 16),
            _InfoCard(
              title: 'Contact Us',
              content: 'hello@mindbloom.app\nwww.mindbloom.app',
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String content;
  const _InfoCard({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.h3),
          const SizedBox(height: 8),
          Text(content,
              style: AppTextStyles.body2.copyWith(color: AppColors.textGrey, height: 1.6)),
        ],
      ),
    );
  }
}
