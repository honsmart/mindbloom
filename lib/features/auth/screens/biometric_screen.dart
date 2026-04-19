import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../providers/auth_provider.dart';
import '../../../shared/widgets/mindbloom_button.dart';

class BiometricScreen extends StatefulWidget {
  const BiometricScreen({super.key});

  @override
  State<BiometricScreen> createState() => _BiometricScreenState();
}

class _BiometricScreenState extends State<BiometricScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  bool _isAuthenticating = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);
    _authenticate();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _authenticate() async {
    setState(() => _isAuthenticating = true);
    final auth = context.read<AuthProvider>();
    final success = await auth.authenticateWithBiometric();
    if (success && mounted) {
      context.go(AppRoutes.main);
    } else {
      setState(() => _isAuthenticating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Logo
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.lock_outline,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              Text(
                'MINDBLOOM',
                textAlign: TextAlign.center,
                style: AppTextStyles.appName,
              ),
              const SizedBox(height: 48),

              // Face ID icon with pulse
              Center(
                child: AnimatedBuilder(
                  animation: _pulseController,
                  builder: (_, __) => Transform.scale(
                    scale: _isAuthenticating
                        ? 0.95 + _pulseController.value * 0.1
                        : 1.0,
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.primary,
                          width: 3,
                        ),
                        color: AppColors.primary.withOpacity(0.08),
                      ),
                      child: const Icon(
                        Icons.face,
                        size: 70,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              Text(
                'Face ID Authentication',
                textAlign: TextAlign.center,
                style: AppTextStyles.h3,
              ),
              const SizedBox(height: 8),
              Text(
                _isAuthenticating
                    ? 'Authenticating...'
                    : 'Touch the Face ID sensor to continue',
                textAlign: TextAlign.center,
                style: AppTextStyles.body2
                    .copyWith(color: AppColors.textGrey),
              ),
              const SizedBox(height: 48),

              if (!_isAuthenticating)
                MindbloomButton(
                  label: 'Try Again',
                  onPressed: _authenticate,
                ),
              const SizedBox(height: 16),

              TextButton(
                onPressed: () => context.go(AppRoutes.login),
                child: Text(
                  'Use password instead',
                  style: AppTextStyles.body2.copyWith(color: AppColors.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
