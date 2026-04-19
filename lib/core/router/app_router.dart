import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/onboarding_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/signup_screen.dart';
import '../../features/auth/screens/otp_screen.dart';
import '../../features/auth/screens/security_screen.dart';
import '../../features/auth/screens/biometric_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/forgot_password_otp_screen.dart';
import '../../features/auth/screens/reset_password_screen.dart';
import '../../features/home/screens/main_screen.dart';
import '../../features/ai_companion/screens/chat_screen.dart';
import '../../features/ai_companion/screens/bloomer_intro_screen.dart';
import '../../features/mood/screens/mood_checkin_screen.dart';
import '../../features/mood/screens/mood_reason_screen.dart';
import '../../features/growth/screens/sleep_screen.dart';
import '../../features/growth/screens/health_score_screen.dart';
import '../../features/therapy/screens/workout_screen.dart';
import '../../features/therapy/screens/premium_screen.dart';
import '../../features/therapy/screens/self_care_screen.dart';
import '../../features/profile/screens/personal_profile_screen.dart';
import '../../features/profile/screens/notification_settings_screen.dart';
import '../../features/notifications/screens/notification_screen.dart';
import '../../features/profile/screens/access_code_screen.dart';
import '../../features/profile/screens/faq_screen.dart';
import '../../features/profile/screens/about_screen.dart';
import '../../features/profile/screens/terms_screen.dart';
import '../../features/profile/screens/privacy_screen.dart';
import '../../features/shared/screens/coming_soon_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String otp = '/otp';
  static const String security = '/security';
  static const String biometric = '/biometric';
  static const String forgotPassword = '/forgot-password';
  static const String forgotPasswordOtp = '/forgot-password-otp';
  static const String resetPassword = '/reset-password';
  static const String main = '/main';

  // Sub-routes — accessed via context.push('${AppRoutes.main}/...')
  static const String bloomerIntro = '/main/bloomer-intro';
  static const String chat = '/main/chat';
  static const String moodCheckin = '/main/mood-checkin';
  static const String moodReason = '/main/mood-reason';
  static const String sleep = '/main/sleep';
  static const String healthScore = '/main/health-score';
  static const String workout = '/main/workout';
  static const String premium = '/main/premium';
  static const String selfCare = '/main/self-care';
  static const String personalProfile = '/main/personal-profile';
  static const String notificationSettings = '/main/notification-settings';
  static const String notifications = '/main/notifications';
  static const String accessCode = '/main/access-code';
  static const String faq = '/main/faq';
  static const String about = '/main/about';
  static const String terms = '/main/terms';
  static const String privacy = '/main/privacy';
  static const String comingSoon = '/main/coming-soon';
}

GoRouter createRouter(BuildContext context) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    redirect: (context, state) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final isLoggedIn = authProvider.isLoggedIn;
      final loc = state.matchedLocation;

      final isOnSplash = loc == AppRoutes.splash;
      final isOnAuth = [
        AppRoutes.onboarding,
        AppRoutes.login,
        AppRoutes.signup,
        AppRoutes.otp,
        AppRoutes.biometric,
        AppRoutes.security,
        AppRoutes.forgotPassword,
        AppRoutes.forgotPasswordOtp,
        AppRoutes.resetPassword,
      ].contains(loc);

      if (!isLoggedIn && !isOnAuth && !isOnSplash) {
        return AppRoutes.login;
      }
      return null;
    },
    routes: [
      // ── Auth flow ──────────────────────────────────────────────
      GoRoute(
        path: AppRoutes.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (_, __) => const SignupScreen(),
      ),
      GoRoute(
        path: AppRoutes.otp,
        builder: (_, state) {
          final email = state.extra is String ? state.extra as String : '';
          return OtpScreen(email: email);
        },
      ),
      GoRoute(
        path: AppRoutes.security,
        builder: (_, __) => const SecurityScreen(),
      ),
      GoRoute(
        path: AppRoutes.biometric,
        builder: (_, __) => const BiometricScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (_, __) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPasswordOtp,
        builder: (_, state) {
          final email = state.extra is String ? state.extra as String : '';
          return ForgotPasswordOtpScreen(email: email);
        },
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        builder: (_, __) => const ResetPasswordScreen(),
      ),

      // ── Main shell + sub-routes ─────────────────────────────────
      GoRoute(
        path: AppRoutes.main,
        builder: (_, __) => MainScreen(),
        routes: [
          GoRoute(
            path: 'bloomer-intro',
            builder: (_, __) => const BloomerIntroScreen(),
          ),
          GoRoute(
            path: 'chat',
            builder: (_, __) => const ChatScreen(),
          ),
          GoRoute(
            path: 'mood-checkin',
            builder: (_, __) => const MoodCheckinScreen(),
          ),
          GoRoute(
            path: 'mood-reason',
            builder: (_, state) {
              final raw = state.extra;
              final answers = (raw is List)
                  ? raw.map((e) => (e as num).toInt()).toList()
                  : <int>[];
              return MoodReasonScreen(moodAnswers: answers);
            },
          ),
          GoRoute(
            path: 'sleep',
            builder: (_, __) => const SleepScreen(),
          ),
          GoRoute(
            path: 'health-score',
            builder: (_, __) => const HealthScoreScreen(),
          ),
          GoRoute(
            path: 'workout',
            builder: (_, __) => const WorkoutScreen(),
          ),
          GoRoute(
            path: 'premium',
            builder: (_, __) => const PremiumScreen(),
          ),
          GoRoute(
            path: 'self-care',
            builder: (_, __) => const SelfCareScreen(),
          ),
          GoRoute(
            path: 'personal-profile',
            builder: (_, __) => const PersonalProfileScreen(),
          ),
          GoRoute(
            path: 'notification-settings',
            builder: (_, __) => const NotificationSettingsScreen(),
          ),
          GoRoute(
            path: 'notifications',
            builder: (_, __) => const NotificationScreen(),
          ),
          GoRoute(
            path: 'access-code',
            builder: (_, __) => const AccessCodeScreen(),
          ),
          GoRoute(
            path: 'faq',
            builder: (_, __) => const FaqScreen(),
          ),
          GoRoute(
            path: 'about',
            builder: (_, __) => const AboutScreen(),
          ),
          GoRoute(
            path: 'terms',
            builder: (_, __) => const TermsScreen(),
          ),
          GoRoute(
            path: 'privacy',
            builder: (_, __) => const PrivacyScreen(),
          ),
          GoRoute(
            path: 'coming-soon',
            builder: (_, state) {
              final name = state.extra is String
                  ? state.extra as String
                  : 'This feature';
              return ComingSoonScreen(featureName: name);
            },
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => context.go(AppRoutes.main),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
}
