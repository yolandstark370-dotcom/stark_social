import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class StarkLoading extends StatelessWidget {
  final double size;
  final Color color;

  const StarkLoading({
    super.key,
    this.size = 36.0,
    this.color = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: size,
        height: size,
        child: CircularProgressIndicator(
          color: color,
          strokeWidth: 3.0,
        ),
      ),
    );
  }
}