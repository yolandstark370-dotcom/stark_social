import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';

class StarkLogo extends StatelessWidget {
  final double size;
  final bool showText;

  const StarkLogo({
    super.key,
    this.size = 100,
    this.showText = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/logo/logo.png',
          width: size,
          height: size,
          errorBuilder: (context, error, stackTrace) => Icon(
            Icons.share_rounded,
            size: size * 0.8,
            color: AppColors.primary,
          ),
        ),
        if (showText) ...[
          AppSpacing.verticalSm,
          Text(
            'STARK SOCIAL',
            style: AppTextStyles.headingMedium,
          ),
        ],
      ],
    );
  }
}