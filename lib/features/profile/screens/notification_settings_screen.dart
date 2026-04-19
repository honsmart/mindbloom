import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/providers/auth_provider.dart';

class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.primary),
        title: Text('Notifications', style: AppTextStyles.h3),
      ),
      body: Consumer<AuthProvider>(
        builder: (_, auth, __) {
          final user = auth.user;
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _NotifSection(
                title: 'General',
                items: [
                  _NotifItem(
                    icon: Icons.notifications_outlined,
                    title: 'Push Notifications',
                    subtitle: 'Receive app notifications',
                    value: user?.pushNotificationsEnabled ?? true,
                    onChanged: auth.updatePushNotifications,
                  ),
                  _NotifItem(
                    icon: Icons.format_quote_outlined,
                    title: 'Daily Assertion',
                    subtitle: 'Get a daily affirmation at 8 AM',
                    value: user?.dailyAssertionReminder ?? false,
                    onChanged: auth.updateDailyAssertion,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _NotifSection(
                title: 'Security',
                items: [
                  _NotifItem(
                    icon: Icons.face,
                    title: 'Face ID',
                    subtitle: 'Require Face ID on app open',
                    value: user?.faceIdEnabled ?? false,
                    onChanged: auth.updateFaceId,
                  ),
                  _NotifItem(
                    icon: Icons.lock_outline,
                    title: 'App Password',
                    subtitle: 'Require password on app open',
                    value: user?.appPasswordEnabled ?? false,
                    onChanged: auth.updateAppPassword,
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _NotifSection extends StatelessWidget {
  final String title;
  final List<_NotifItem> items;

  const _NotifSection({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.body2.copyWith(
              color: AppColors.textGrey, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: items.asMap().entries.map((e) {
              final i = e.key;
              final item = e.value;
              return Column(
                children: [
                  SwitchListTile(
                    secondary: Icon(item.icon, color: AppColors.primary),
                    title: Text(item.title, style: AppTextStyles.body1),
                    subtitle: Text(item.subtitle,
                        style: AppTextStyles.caption),
                    value: item.value,
                    onChanged: item.onChanged,
                    activeColor: AppColors.primary,
                  ),
                  if (i < items.length - 1)
                    const Divider(height: 1, indent: 56),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _NotifItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final Future<void> Function(bool) onChanged;

  const _NotifItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });
}
