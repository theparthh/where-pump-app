import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../model/station_model.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class StationDetailsHeader extends StatelessWidget {
  final StationModel station;

  const StationDetailsHeader({super.key, required this.station});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: const BoxDecoration(
        color: AppColors.secondary,
        border: Border(bottom: BorderSide(color: AppColors.cardBorder)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: _getBrandColor(),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Text(
                  station.brandName,
                  style: AppTextStyles.labelMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                  vertical: AppSpacing.sm,
                ),
                decoration: BoxDecoration(
                  color: station.isOpen
                      ? AppColors.successLight.withValues(alpha: 0.1)
                      : AppColors.errorLight.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  border: Border.all(
                    color: station.isOpen
                        ? AppColors.successLight
                        : AppColors.errorLight,
                    width: 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: station.isOpen
                            ? AppColors.successLight
                            : AppColors.errorLight,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      station.isOpen ? AppStrings.openNow : AppStrings.closed,
                      style: AppTextStyles.labelMedium.copyWith(
                        color: station.isOpen
                            ? AppColors.successLight
                            : AppColors.errorLight,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            station.name,
            style: AppTextStyles.h2.copyWith(color: AppColors.textPrimary),
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.ratingBackground,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppColors.ratingBorder,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star_rounded, size: 18, color: AppColors.ratingIcon),
                const SizedBox(width: 4),
                Text(
                  station.rating.toString(),
                  style: AppTextStyles.labelLarge.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.ratingText,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  '(120 ${AppStrings.reviews})',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getBrandColor() {
    switch (station.brand) {
      case StationBrand.nayara:
        return AppColors.brandNayara;
      case StationBrand.shell:
        return AppColors.brandShell;
      case StationBrand.hp:
        return AppColors.brandHP;
      case StationBrand.indian:
        return AppColors.brandIndian;
      case StationBrand.reliance:
        return AppColors.brandReliance;
      case StationBrand.other:
        return AppColors.primary;
    }
  }
}
