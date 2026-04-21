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
          horizontal: AppSpacing.xs,
          vertical: AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: _getBorderColor(),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isBooked
              ? null // No shadow for booked slots
              : isSelected
                  ? [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.2),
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
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                time,
                style: AppTextStyles.labelMedium.copyWith(
                  color: _getTextColor(),
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  fontSize: 12,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
              ),
            ),
            const SizedBox(height: 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                isBooked ? 'Booked' : 'Expires in 15 min',
                style: TextStyle(
                  color: _getSubtitleColor(),
                  fontSize: 8,
                  fontWeight: FontWeight.w400,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getSubtitleColor() {
    if (isBooked) {
      return Colors.grey.shade400; // Grey subtitle for booked slots
    } else if (isSelected) {
      return AppColors.surface.withValues(alpha: 0.8);
    } else {
      return AppColors.textSecondary.withValues(alpha: 0.7);
    }
  }

  Color _getBackgroundColor() {
    if (isBooked) {
      return Colors.grey.shade200; // Light grey for booked slots
    } else if (isSelected) {
      return AppColors.primary;
    } else {
      return AppColors.surface;
    }
  }

  Color _getBorderColor() {
    if (isBooked) {
      return Colors.grey.shade300; // Light grey border for booked slots
    } else if (isSelected) {
      return AppColors.primary;
    } else {
      return AppColors.border;
    }
  }

  Color _getTextColor() {
    if (isBooked) {
      return Colors.grey.shade500; // Grey text for booked slots
    } else if (isSelected) {
      return AppColors.surface;
    } else {
      return AppColors.textPrimary;
    }
  }
}
