import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_router.dart';

class PremiumScreen extends StatefulWidget {
  const PremiumScreen({super.key});

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  int _selectedPlan = 1; // 0=weekly, 1=monthly (default), 2=yearly

  void _showComingSoon() {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(28, 32, 28, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Coming soon',
                style: AppTextStyles.h3.copyWith(color: AppColors.textDark),
              ),
              const SizedBox(height: 12),
              Text(
                'This feature will be launched\nlater,  stay tuned',
                textAlign: TextAlign.center,
                style: AppTextStyles.body2.copyWith(color: AppColors.textGrey),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  'OK',
                  style: AppTextStyles.body1.copyWith(color: AppColors.textDark),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Back arrow ──
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.primary),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // ── Crown icon ──
                    Icon(Icons.workspace_premium, color: AppColors.primary, size: 64),
                    const SizedBox(height: 16),

                    // ── Title ──
                    Text(
                      'Upgrade to premium',
                      style: AppTextStyles.h3.copyWith(
                        color: AppColors.primary,
                        fontSize: 22,
                      ),
                    ),
                    const SizedBox(height: 8),

                    // ── Subtitle ──
                    Text(
                      'Gain access to  our professional\ntherapist, access to relaxing music.',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body2.copyWith(
                        color: AppColors.textGrey,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 28),

                    // ── Feature rows ──
                    _FeatureRow(
                      icon: Icons.self_improvement,
                      label: 'Our therapist',
                      onTap: () => context.push(
                          '${AppRoutes.main}/coming-soon',
                          extra: 'Our therapist'),
                    ),
                    const SizedBox(height: 14),
                    _FeatureRow(
                      icon: Icons.headphones,
                      label: 'Soothing music',
                      onTap: () => context.push(
                          '${AppRoutes.main}/coming-soon',
                          extra: 'Soothing music'),
                    ),
                    const SizedBox(height: 32),

                    // ── Pricing cards ──
                    Row(
                      children: [
                        Expanded(
                          child: _PricingCard(
                            price: '\$ 3.99',
                            period: '/ month',
                            detail1: '1 Week',
                            detail2: '1 Device',
                            isSelected: _selectedPlan == 0,
                            onTap: () => setState(() => _selectedPlan = 0),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _PricingCard(
                            price: '\$ 2.99',
                            period: '/ month',
                            detail1: '1 Month',
                            detail2: '2 Devices',
                            isSelected: _selectedPlan == 1,
                            onTap: () => setState(() => _selectedPlan = 1),
                            topLabel: '0',
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _PricingCard(
                            price: '\$ 1.99',
                            period: '/ month',
                            detail1: '1 Year',
                            detail2: '4 Devices',
                            isSelected: _selectedPlan == 2,
                            onTap: () => setState(() => _selectedPlan = 2),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // ── Subscribe button ──
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => context.push(
                            '${AppRoutes.main}/coming-soon',
                            extra: 'Premium subscriptions'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          elevation: 0,
                        ),
                        child: Text('Subscribe Now', style: AppTextStyles.button),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // ── Fine print ──
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: AppTextStyles.caption
                            .copyWith(color: AppColors.textGrey),
                        children: [
                          const TextSpan(text: 'Renew Automatically, '),
                          TextSpan(
                            text: 'Cancel',
                            style: AppTextStyles.caption.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600),
                          ),
                          const TextSpan(text: '  Anytime'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _FeatureRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFDDDDDD)),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 22),
            const SizedBox(width: 14),
            Text(
              label,
              style: AppTextStyles.body1.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PricingCard extends StatelessWidget {
  final String price;
  final String period;
  final String detail1;
  final String detail2;
  final bool isSelected;
  final VoidCallback onTap;
  final String? topLabel;

  const _PricingCard({
    required this.price,
    required this.period,
    required this.detail1,
    required this.detail2,
    required this.isSelected,
    required this.onTap,
    this.topLabel,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.navy : const Color(0xFFD8E4F0),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            if (topLabel != null)
              Text(
                topLabel!,
                style: AppTextStyles.caption.copyWith(
                  color: isSelected ? Colors.white70 : AppColors.textGrey,
                ),
              ),
            Text(
              price,
              textAlign: TextAlign.center,
              style: AppTextStyles.body1.copyWith(
                color: isSelected ? Colors.white : AppColors.textDark,
                fontWeight: FontWeight.w700,
                fontSize: 13,
              ),
            ),
            Text(
              period,
              textAlign: TextAlign.center,
              style: AppTextStyles.caption.copyWith(
                color: isSelected ? Colors.white70 : AppColors.textGrey,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary
                    : const Color(0xFF8BACC8),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Text(
                    detail1,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.caption
                        .copyWith(color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    detail2,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.caption.copyWith(color: Colors.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
