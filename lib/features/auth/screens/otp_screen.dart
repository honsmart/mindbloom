import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../providers/auth_provider.dart';
import '../../../shared/widgets/mindbloom_button.dart';
import '../../../shared/widgets/logo_header.dart';

class OtpScreen extends StatefulWidget {
  final String email;
  const OtpScreen({super.key, required this.email});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  String _otpCode = '';
  int _remainingSeconds = AppConstants.otpExpirySeconds;
  Timer? _timer;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _remainingSeconds = AppConstants.otpExpirySeconds;
    _canResend = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_remainingSeconds <= 0) {
        t.cancel();
        setState(() => _canResend = true);
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String get _timerText {
    final m = _remainingSeconds ~/ 60;
    final s = _remainingSeconds % 60;
    return '${m.toString().padLeft(1, '0')}:${s.toString().padLeft(2, '0')}';
  }

  String _maskEmail(String email) {
    if (!email.contains('@')) return email;
    final parts = email.split('@');
    final masked = '*' * (parts[0].length + 5);
    return '$masked@${parts[1]}';
  }

  Future<void> _verify() async {
    if (_otpCode.length < AppConstants.otpLength) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter the complete OTP'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }
    final auth = context.read<AuthProvider>();
    final success = await auth.verifyOtp(_otpCode);
    if (success && mounted) {
      context.go(AppRoutes.security);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(auth.errorMessage ?? 'Invalid OTP'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  Future<void> _resend() async {
    final auth = context.read<AuthProvider>();
    await auth.resendOtp();
    _startTimer();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('A new OTP has been sent to your email'),
          backgroundColor: AppColors.success,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              const LogoHeader(),
              const SizedBox(height: 48),

              // Envelope icon
              Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primary, width: 3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.email_outlined,
                    size: 56,
                    color: AppColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              Text(
                'We sent you a code',
                textAlign: TextAlign.center,
                style: AppTextStyles.h3.copyWith(color: AppColors.secondary),
              ),
              const SizedBox(height: 8),
              Text(
                'Enter it below to verify',
                textAlign: TextAlign.center,
                style: AppTextStyles.body2.copyWith(color: AppColors.textGrey),
              ),
              const SizedBox(height: 4),
              Text(
                _maskEmail(widget.email),
                textAlign: TextAlign.center,
                style: AppTextStyles.body2.copyWith(color: AppColors.textGrey),
              ),
              const SizedBox(height: 32),

              // OTP input
              PinCodeTextField(
                appContext: context,
                length: AppConstants.otpLength,
                onChanged: (v) => setState(() => _otpCode = v),
                onCompleted: (_) => _verify(),
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(12),
                  fieldHeight: 60,
                  fieldWidth: 60,
                  activeFillColor: AppColors.surface,
                  inactiveFillColor: AppColors.surface,
                  selectedFillColor: AppColors.surface,
                  activeColor: AppColors.primary,
                  inactiveColor: AppColors.inputBorder,
                  selectedColor: AppColors.primary,
                ),
                enableActiveFill: true,
                keyboardType: TextInputType.number,
                cursorColor: AppColors.primary,
                textStyle: AppTextStyles.h3,
              ),
              const SizedBox(height: 16),

              // Timer
              Text(
                _canResend
                    ? 'Code expired'
                    : 'The code will expire in $_timerText',
                textAlign: TextAlign.center,
                style: AppTextStyles.caption,
              ),
              const SizedBox(height: 32),

              // Verify button
              Consumer<AuthProvider>(
                builder: (_, auth, __) => MindbloomButton(
                  label: 'Verify',
                  isLoading: auth.isLoading,
                  onPressed: _verify,
                ),
              ),
              const SizedBox(height: 20),

              // Resend
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Didn't receive an email? ",
                    style:
                        AppTextStyles.body2.copyWith(color: AppColors.textGrey),
                  ),
                  GestureDetector(
                    onTap: _canResend ? _resend : null,
                    child: Text(
                      'Resend',
                      style: AppTextStyles.body2.copyWith(
                        color:
                            _canResend ? AppColors.primary : AppColors.textGrey,
                      ),
                    ),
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
