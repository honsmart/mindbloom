import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.primary),
        title: Text('Privacy Policy', style: AppTextStyles.h3),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: _PrivacyContent(),
      ),
    );
  }
}

class _PrivacyContent extends StatelessWidget {
  const _PrivacyContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Last updated: January 2025', style: AppTextStyles.caption),
        const SizedBox(height: 20),
        ...[
          ('What We Collect',
              'We collect information you provide (name, email), mood entries, sleep data, and chat messages. This data is used solely to provide the app\'s features.'),
          ('How We Store Data',
              'Most data is stored locally on your device using secure storage. We do not upload your personal wellness data to external servers without your consent.'),
          ('AI Companion',
              'When you chat with Bloomer, your messages are sent to our AI service to generate responses. We do not store these messages on external servers beyond what is needed for the response.'),
          ('Third-Party Services',
              'We use Google Sign-In for authentication. Their privacy policies apply to data processed by their services.'),
          ('Data Retention',
              'You can delete your account and all associated data at any time from the Profile screen.'),
          ('Children\'s Privacy',
              'MindBloom is designed for users 13 and older. We do not knowingly collect data from children under 13.'),
          ('Your Rights',
              'You have the right to access, correct, or delete your personal data. Contact us at privacy@mindbloom.app.'),
          ('Contact',
              'For privacy questions or requests, contact us at privacy@mindbloom.app.'),
        ].map((s) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(s.$1,
                style: AppTextStyles.body1.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(s.$2,
                style: AppTextStyles.body2
                    .copyWith(color: AppColors.textGrey, height: 1.6)),
            const SizedBox(height: 20),
          ],
        )),
      ],
    );
  }
}
