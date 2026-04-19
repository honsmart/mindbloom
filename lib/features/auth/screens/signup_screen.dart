import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../providers/auth_provider.dart';
import '../../../shared/widgets/mindbloom_button.dart';
import '../../../shared/widgets/mindbloom_text_field.dart';
import '../../../shared/widgets/logo_header.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  bool _hasMinLength(String v) => v.length >= 6;
  bool _hasNumber(String v) => v.contains(RegExp(r'\d'));
  bool _hasSpecial(String v) => v.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
  bool _hasUppercase(String v) => v.contains(RegExp(r'[A-Z]'));
  bool _hasLowercase(String v) => v.contains(RegExp(r'[a-z]'));

  Future<void> _signUp() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final success = await auth.signUp(
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
    );
    if (success && mounted) {
      context.push(AppRoutes.otp, extra: _emailCtrl.text.trim());
    } else if (mounted && auth.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(auth.errorMessage!),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  Future<void> _googleSignIn() async {
    final auth = context.read<AuthProvider>();
    final success = await auth.signInWithGoogle();
    if (success && mounted) context.go(AppRoutes.main);
  }

  @override
  Widget build(BuildContext context) {
    final password = _passwordCtrl.text;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 24),
                const LogoHeader(),
                const SizedBox(height: 40),

                // Name
                MindbloomTextField(
                  controller: _nameCtrl,
                  hint: 'Name',
                  prefixIcon: Icons.person_outline,
                  validator: (v) =>
                      v == null || v.isEmpty ? 'Please enter your name' : null,
                ),
                const SizedBox(height: 16),

                // Email
                MindbloomTextField(
                  controller: _emailCtrl,
                  hint: 'Zarajohn007@gmail.com',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.isEmpty)
                      return 'Please enter your email';
                    if (!v.contains('@')) return 'Invalid email';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Password
                StatefulBuilder(
                  builder: (_, setInner) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MindbloomTextField(
                        controller: _passwordCtrl,
                        hint: 'Password',
                        prefixIcon: Icons.lock_outline,
                        obscureText: _obscurePassword,
                        onChanged: (_) => setInner(() {}),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: AppColors.primary,
                          ),
                          onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword),
                        ),
                        validator: (v) {
                          if (v == null || v.isEmpty) {
                            return 'Please enter a password';
                          }
                          if (!_hasMinLength(v)) {
                            return 'Password must be at least 6 characters';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 8),
                      Padding(
                        padding: const EdgeInsets.only(left: 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'The password should',
                              style: AppTextStyles.caption
                                  .copyWith(color: AppColors.primary),
                            ),
                            const SizedBox(height: 4),
                            _PasswordRule(
                                label: 'be at least 6 characters long',
                                met: _hasMinLength(password)),
                            _PasswordRule(
                                label: 'contain a number',
                                met: _hasNumber(password)),
                            _PasswordRule(
                                label:
                                    'contain a special character (eg !, @, *, #)',
                                met: _hasSpecial(password)),
                            _PasswordRule(
                                label: 'contain an uppercase',
                                met: _hasUppercase(password)),
                            _PasswordRule(
                                label: 'contain a lowercase',
                                met: _hasLowercase(password)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Sign up
                Consumer<AuthProvider>(
                  builder: (_, auth, __) => MindbloomButton(
                    label: 'Sign up',
                    isLoading: auth.isLoading,
                    onPressed: _signUp,
                  ),
                ),
                const SizedBox(height: 16),

                // Google
                MindbloomButton(
                  label: 'Sign up with Google',
                  isOutlined: true,
                  icon: _GoogleIcon(),
                  onPressed: _googleSignIn,
                ),
                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: AppTextStyles.body2
                          .copyWith(color: AppColors.textGrey),
                    ),
                    GestureDetector(
                      onTap: () => context.go(AppRoutes.login),
                      child: Text(
                        'Sign in',
                        style: AppTextStyles.body2
                            .copyWith(color: AppColors.primary),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PasswordRule extends StatelessWidget {
  final String label;
  final bool met;

  const _PasswordRule({required this.label, required this.met});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Row(
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: met ? AppColors.success : AppColors.textGrey,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTextStyles.caption.copyWith(
              color: met ? AppColors.success : AppColors.textGrey,
            ),
          ),
        ],
      ),
    );
  }
}

class _GoogleIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/google.png',
      width: 20,
      height: 20,
      fit: BoxFit.contain,
    );
  }
}
