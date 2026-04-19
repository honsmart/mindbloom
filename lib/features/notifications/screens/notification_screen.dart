import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = <_NotificationItem>[
      const _NotificationItem(
        title: 'Daily affirmation is ready 🌸',
        message: 'Tap to read your affirmation for today.',
        time: '8:00 AM',
        icon: Icons.wb_sunny_outlined,
      ),
      const _NotificationItem(
        title: 'Mood check-in reminder',
        message: 'Take 1 minute to log how you feel.',
        time: 'Yesterday',
        icon: Icons.mood_outlined,
      ),
      const _NotificationItem(
        title: 'Welcome to MindBloom',
        message: 'Your wellness journey starts now.',
        time: '2 days ago',
        icon: Icons.favorite_outline,
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textDark,
        title: Text('Notifications', style: AppTextStyles.h3),
      ),
      body: notifications.isEmpty
          ? Center(
              child: Text(
                'No notifications yet',
                style: AppTextStyles.body1.copyWith(color: AppColors.textGrey),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
              itemBuilder: (context, index) {
                final item = notifications[index];
                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.12),
                          shape: BoxShape.circle,
                        ),
                        child:
                            Icon(item.icon, color: AppColors.primary, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.title, style: AppTextStyles.body1),
                            const SizedBox(height: 4),
                            Text(
                              item.message,
                              style: AppTextStyles.body2
                                  .copyWith(color: AppColors.textGrey),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item.time,
                              style: AppTextStyles.caption
                                  .copyWith(color: AppColors.textGrey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemCount: notifications.length,
            ),
    );
  }
}

class _NotificationItem {
  final String title;
  final String message;
  final String time;
  final IconData icon;

  const _NotificationItem({
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
  });
}
