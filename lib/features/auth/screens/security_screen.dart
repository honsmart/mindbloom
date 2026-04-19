import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';
import '../providers/auth_provider.dart';
import '../../../shared/widgets/mindbloom_button.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  bool _appPassword = false;
  bool _faceId = false;

  Future<void> _continue() async {
    final auth = context.read<AuthProvider>();
    await auth.updateAppPassword(_appPassword);
    await auth.updateFaceId(_faceId);
    if (mounted) context.go(AppRoutes.main);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
          onPressed: () => context.pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 16),
            _ToggleRow(
              label: 'App Password',
              value: _appPassword,
              onChanged: (v) => setState(() => _appPassword = v),
            ),
            const SizedBox(height: 16),
            _ToggleRow(
              label: 'Face ID',
              value: _faceId,
              onChanged: (v) => setState(() => _faceId = v),
            ),
            const Spacer(),
            MindbloomButton(label: 'Continue', onPressed: _continue),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary.withOpacity(0.4)),
        borderRadius: BorderRadius.circular(12),
        color: AppColors.surface,
      ),
      child: SwitchListTile(
        title: Text(label, style: AppTextStyles.body1.copyWith(color: AppColors.primary)),
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
      ),
    );
  }
}
