import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class LogoHeader extends StatelessWidget {
  final double logoSize;
  final bool showText;

  const LogoHeader({super.key, this.logoSize = 36, this.showText = true});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: logoSize,
          height: logoSize,
          child: Image.asset(
            'assets/images/logo.png',
            fit: BoxFit.contain,
          ),
        ),
        if (showText) ...[
          const SizedBox(width: 8),
          Text(
            'MINDBLOOM',
            style: AppTextStyles.appName.copyWith(
              fontSize: 18,
              letterSpacing: 2,
              color: AppColors.primary,
            ),
          ),
        ],
      ],
    );
  }
}
