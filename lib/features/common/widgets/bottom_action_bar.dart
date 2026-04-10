import 'package:flutter/material.dart';
import 'custom_button.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

class BottomActionBar extends StatelessWidget {
  final String buttonText;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;

  const BottomActionBar({
    super.key,
    required this.buttonText,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.border)),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: CustomButton(
            text: buttonText,
            onPressed: isLoading ? null : onPressed,
            icon: icon,
            isLoading: isLoading),
      ),
    );
  }
}
