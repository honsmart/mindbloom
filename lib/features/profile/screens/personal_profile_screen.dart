import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../shared/widgets/mindbloom_button.dart';
import '../../../shared/widgets/mindbloom_text_field.dart';

class PersonalProfileScreen extends StatefulWidget {
  const PersonalProfileScreen({super.key});

  @override
  State<PersonalProfileScreen> createState() => _PersonalProfileScreenState();
}

class _PersonalProfileScreenState extends State<PersonalProfileScreen> {
  late TextEditingController _nameCtrl;
  late TextEditingController _emailCtrl;
  late TextEditingController _phoneCtrl;
  late TextEditingController _dobCtrl;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthProvider>().user;
    _nameCtrl = TextEditingController(text: user?.name ?? '');
    _emailCtrl = TextEditingController(text: user?.email ?? '');
    _phoneCtrl = TextEditingController(text: user?.phone ?? '');
    _dobCtrl = TextEditingController(text: user?.dateOfBirth ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _dobCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    await context.read<AuthProvider>().updateProfile(
          name: _nameCtrl.text.trim(),
          phone: _phoneCtrl.text.trim(),
          dateOfBirth: _dobCtrl.text.trim(),
        );
    if (mounted) {
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated!'),
          backgroundColor: AppColors.success,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.primary),
        title: Text('Personal Profile', style: AppTextStyles.h3),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Avatar
            Center(
              child: Stack(
                children: [
                  Consumer<AuthProvider>(
                    builder: (_, auth, __) => CircleAvatar(
                      radius: 50,
                      backgroundColor: AppColors.primary.withOpacity(0.15),
                      backgroundImage: auth.user?.photoUrl != null
                          ? NetworkImage(auth.user!.photoUrl!)
                          : null,
                      child: auth.user?.photoUrl == null
                          ? Text(
                              (auth.user?.name.isNotEmpty == true)
                                  ? auth.user!.name[0].toUpperCase()
                                  : 'U',
                              style: AppTextStyles.h1.copyWith(
                                  color: AppColors.primary,
                                  fontStyle: FontStyle.normal),
                            )
                          : null,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(Icons.edit, color: Colors.white, size: 16),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            MindbloomTextField(
              controller: _nameCtrl,
              hint: 'Full Name',
              prefixIcon: Icons.person_outline,
            ),
            const SizedBox(height: 16),

            MindbloomTextField(
              controller: _emailCtrl,
              hint: 'Email',
              prefixIcon: Icons.email_outlined,
              enabled: false,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),

            MindbloomTextField(
              controller: _phoneCtrl,
              hint: 'Phone Number',
              prefixIcon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),

            MindbloomTextField(
              controller: _dobCtrl,
              hint: 'Date of Birth (DD/MM/YYYY)',
              prefixIcon: Icons.cake_outlined,
              keyboardType: TextInputType.datetime,
            ),
            const SizedBox(height: 32),

            MindbloomButton(
              label: 'Save Changes',
              isLoading: _saving,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}
