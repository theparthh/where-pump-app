import 'package:flutter/material.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class SlotChip extends StatelessWidget {
  final String time;
  final bool isSelected;
  final bool isBooked;
  final VoidCallback? onTap;

  const SlotChip({
    super.key,
    required this.time,
    this.isSelected = false,
    this.isBooked = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isBooked ? null : onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: _getBorderColor(),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : [
                  BoxShadow(
                    color: AppColors.shadow,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              time,
              style: AppTextStyles.labelMedium.copyWith(
                color: _getTextColor(),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    if (isBooked) {
      return AppColors.surfaceVariant;
    } else if (isSelected) {
      return AppColors.primary;
    } else {
      return AppColors.surface;
    }
  }

  Color _getBorderColor() {
    if (isBooked) {
      return AppColors.border;
    } else if (isSelected) {
      return AppColors.primary;
    } else {
      return AppColors.border;
    }
  }

  Color _getTextColor() {
    if (isBooked) {
      return AppColors.textTertiary;
    } else if (isSelected) {
      return AppColors.surface;
    } else {
      return AppColors.textPrimary;
    }
  }
}
