import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../core/services/storage_service.dart';
import 'main_screen.dart';

const List<String> _assertions = [
  'I love myself for who I am',
  'I am capable of amazing things',
  'I choose peace and positivity today',
  'I am worthy of happiness and love',
  'I grow stronger every single day',
  'I embrace challenges as opportunities',
  'I am enough, just as I am',
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<void> _openBloomerChatFlow() async {
    final storage = StorageService.instance;
    if (!storage.hasSeenBloomerIntro) {
      if (!mounted) return;
      context.push(AppRoutes.bloomerIntro);
      return;
    }

    if (!mounted) return;
    context.push(AppRoutes.chat);
  }

  void _showAssertionModal() {
    final index = DateTime.now().day % _assertions.length;
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      builder: (_) => _AssertionModal(assertion: _assertions[index]),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final firstName = auth.user?.name.split(' ').first ?? 'Friend';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Top bar ──
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hi, $firstName 👋',
                          style: AppTextStyles.h2
                              .copyWith(fontStyle: FontStyle.normal),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'How are you feeling today?',
                          style: AppTextStyles.body2
                              .copyWith(color: AppColors.textGrey),
                        ),
                      ],
                    ),
                  ),
                  // Notification bell
                  GestureDetector(
                    onTap: () => context.push(AppRoutes.notifications),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.notifications_outlined,
                        color: AppColors.primary,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ── Mood check-in card (full width, pink) ──
              GestureDetector(
                onTap: () => context.push('${AppRoutes.main}/mood-checkin'),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.35),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'How do you feel\ntoday?',
                              style: AppTextStyles.h3
                                  .copyWith(color: Colors.white, height: 1.3),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 7),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.25),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Check in now',
                                style: AppTextStyles.caption.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Mood emoji cluster
                      Container(
                        width: 88,
                        height: 88,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.15),
                          border: Border.all(
                              color: Colors.white.withOpacity(0.4), width: 2),
                        ),
                        child: const Center(
                          child: Text('😊', style: TextStyle(fontSize: 44)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // ── Middle row: Assertion + Diary ──
              Row(
                children: [
                  // Assertion card (red/coral)
                  Expanded(
                    child: GestureDetector(
                      onTap: _showAssertionModal,
                      child: Container(
                        height: 160,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: AppColors.cardRed,
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.cardRed.withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Assertion\nfor the day',
                              style: AppTextStyles.body1
                                  .copyWith(color: Colors.white, height: 1.3),
                            ),
                            const Spacer(),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Image.asset(
                                  'assets/images/mailcheck.png',
                                  width: 30,
                                  height: 30,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  // My Diary card (navy)
                  Expanded(
                    child: GestureDetector(
                      onTap: () => MainScreen.switchTab(1),
                      child: Container(
                        height: 160,
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: AppColors.navy,
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.navy.withOpacity(0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'My Diary',
                              style: AppTextStyles.body1
                                  .copyWith(color: Colors.white),
                            ),
                            const Spacer(),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Image.asset(
                                  'assets/images/penand note.png',
                                  width: 30,
                                  height: 30,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // ── Chat with Bloomer (blue-grey) ──
              GestureDetector(
                onTap: _openBloomerChatFlow,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: AppColors.cardBlueGrey,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.cardBlueGrey.withOpacity(0.35),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Chat with Bloomer',
                              style: AppTextStyles.h3
                                  .copyWith(color: Colors.white),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Your AI wellness companion',
                              style: AppTextStyles.body2
                                  .copyWith(color: Colors.white70),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 7),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.25),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Start chatting',
                                style: AppTextStyles.caption.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Bloomer avatar
                      Container(
                        width: 84,
                        height: 84,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Colors.white.withOpacity(0.5), width: 2),
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/aiimage.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // ── Quick actions ──
              Text('Quick Actions', style: AppTextStyles.h3),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _QuickAction(
                    icon: Icons.fitness_center,
                    label: 'Workout',
                    color: const Color(0xFFE74C3C),
                    onTap: () => context.push('${AppRoutes.main}/workout'),
                  ),
                  _QuickAction(
                    icon: Icons.spa_outlined,
                    label: 'Self Care',
                    color: AppColors.primary,
                    onTap: () => context.push('${AppRoutes.main}/self-care'),
                  ),
                  _QuickAction(
                    icon: Icons.bedtime_outlined,
                    label: 'Sleep',
                    color: AppColors.navy,
                    onTap: () => context.push('${AppRoutes.main}/sleep'),
                  ),
                  _QuickAction(
                    icon: Icons.monitor_heart_outlined,
                    label: 'Health',
                    color: const Color(0xFF27AE60),
                    onTap: () => context.push('${AppRoutes.main}/health-score'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 6),
          Text(label,
              style: AppTextStyles.caption.copyWith(
                  fontWeight: FontWeight.w600, color: AppColors.textDark)),
        ],
      ),
    );
  }
}

// ── Assertion Modal ──
class _AssertionModal extends StatefulWidget {
  final String assertion;
  const _AssertionModal({required this.assertion});

  @override
  State<_AssertionModal> createState() => _AssertionModalState();
}

class _AssertionModalState extends State<_AssertionModal> {
  bool _isLiked = false;

  void _toggleLike() {
    setState(() => _isLiked = !_isLiked);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isLiked ? 'Added to favorites ❤️' : 'Removed from favorites',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28),
      child: Container(
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: AppColors.cardBlueGrey,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.wb_cloudy_outlined,
                    color: Colors.white70, size: 28),
                Text(
                  'Assertion for the day',
                  style: AppTextStyles.caption.copyWith(
                      color: Colors.white70, fontWeight: FontWeight.w600),
                ),
                IconButton(
                  onPressed: _toggleLike,
                  icon: Icon(
                    _isLiked ? Icons.favorite : Icons.favorite_border,
                    color: AppColors.primary,
                    size: 28,
                  ),
                  splashRadius: 20,
                ),
              ],
            ),
            const SizedBox(height: 28),
            const Text('🌸', style: TextStyle(fontSize: 48)),
            const SizedBox(height: 20),
            Text(
              '"${widget.assertion}"',
              textAlign: TextAlign.center,
              style: AppTextStyles.h3
                  .copyWith(color: Colors.white, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () async {
                  await Share.share(
                    '🌸 Daily affirmation from MindBloom:\n\n"${widget.assertion}"\n\n#MindBloom #Wellness',
                    subject: 'My affirmation for today',
                  );
                  if (context.mounted) {
                    Navigator.pop(context);
                  }
                },
                icon: const Icon(Icons.share_outlined, color: Colors.white),
                label: const Text('Share',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.navy,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)),
                  elevation: 0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
