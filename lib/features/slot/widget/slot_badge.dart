import 'package:flutter/material.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class SlotBadge extends StatelessWidget {
  final String startTime;
  final String endTime;
  final int? pumpNumber;

  const SlotBadge({
    super.key,
    required this.startTime,
    required this.endTime,
    this.pumpNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.accent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        border: Border.all(color: AppColors.accent.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.access_time, size: 16, color: AppColors.accent),
          const SizedBox(width: AppSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$startTime - $endTime',
                style: AppTextStyles.labelMedium.copyWith(
                  color: AppColors.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (pumpNumber != null) ...[
                const SizedBox(height: 2),
                Text(
                  'Pump $pumpNumber',
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.accent,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
