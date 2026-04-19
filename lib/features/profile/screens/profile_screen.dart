import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../auth/providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text('Profile', style: AppTextStyles.h3)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Avatar and name
            Center(
              child: Column(
                children: [
                  Container(
                    width: 104,
                    height: 104,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primary, width: 3),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(3),
                      child: CircleAvatar(
                        radius: 48,
                        backgroundColor: AppColors.primary.withOpacity(0.12),
                        backgroundImage: user?.photoUrl != null
                            ? NetworkImage(user!.photoUrl!)
                            : null,
                        child: user?.photoUrl == null
                            ? Text(
                                (user?.name.isNotEmpty == true)
                                    ? user!.name[0].toUpperCase()
                                    : 'U',
                                style: AppTextStyles.h1.copyWith(
                                    color: AppColors.primary,
                                    fontStyle: FontStyle.normal),
                              )
                            : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    user?.name ?? 'User',
                    style: AppTextStyles.h3,
                  ),
                  Text(
                    user?.email ?? '',
                    style: AppTextStyles.body2.copyWith(color: AppColors.textGrey),
                  ),
                  if (user?.isPremium == true) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Premium',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Menu sections
            _Section(
              title: 'Account',
              items: [
                _MenuItem(
                  icon: Icons.person_outline,
                  label: 'Personal Profile',
                  onTap: () =>
                      context.push('${AppRoutes.main}/personal-profile'),
                ),
                _MenuItem(
                  icon: Icons.notifications_outlined,
                  label: 'Notifications',
                  onTap: () => context
                      .push('${AppRoutes.main}/notification-settings'),
                ),
                _MenuItem(
                  icon: Icons.lock_outline,
                  label: 'Access Code',
                  onTap: () =>
                      context.push('${AppRoutes.main}/access-code'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            _Section(
              title: 'App',
              items: [
                _MenuItem(
                  icon: Icons.help_outline,
                  label: 'FAQ',
                  onTap: () => context.push('${AppRoutes.main}/faq'),
                ),
                _MenuItem(
                  icon: Icons.info_outline,
                  label: 'About',
                  onTap: () => context.push('${AppRoutes.main}/about'),
                ),
                _MenuItem(
                  icon: Icons.description_outlined,
                  label: 'Terms of Service',
                  onTap: () => context.push('${AppRoutes.main}/terms'),
                ),
                _MenuItem(
                  icon: Icons.privacy_tip_outlined,
                  label: 'Privacy Policy',
                  onTap: () => context.push('${AppRoutes.main}/privacy'),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Logout
            _Section(
              title: '',
              items: [
                _MenuItem(
                  icon: Icons.logout,
                  label: 'Sign Out',
                  textColor: AppColors.error,
                  iconColor: AppColors.error,
                  onTap: () async {
                    await context.read<AuthProvider>().logout();
                    if (context.mounted) context.go(AppRoutes.login);
                  },
                ),
              ],
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<_MenuItem> items;

  const _Section({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.isNotEmpty) ...[
          Text(
            title,
            style: AppTextStyles.body2.copyWith(
                color: AppColors.textGrey, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
        ],
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: items.asMap().entries.map((entry) {
              final i = entry.key;
              final item = entry.value;
              return Column(
                children: [
                  ListTile(
                    leading: Icon(item.icon,
                        color: item.iconColor ?? AppColors.primary),
                    title: Text(
                      item.label,
                      style: AppTextStyles.body1.copyWith(
                        color: item.textColor ?? AppColors.textDark,
                      ),
                    ),
                    trailing: item.onTap != null
                        ? const Icon(Icons.chevron_right,
                            color: AppColors.textGrey)
                        : null,
                    onTap: item.onTap,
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

class _MenuItem {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final Color? textColor;
  final Color? iconColor;

  const _MenuItem({
    required this.icon,
    required this.label,
    this.onTap,
    this.textColor,
    this.iconColor,
  });
}
