import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class PumpSelector extends StatelessWidget {
  final int pumpCount;
  final int selectedPump;
  final Function(int) onPumpSelected;

  const PumpSelector({
    super.key,
    required this.pumpCount,
    required this.selectedPump,
    required this.onPumpSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.selectPump, style: AppTextStyles.h4),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: List.generate(pumpCount, (index) {
            final pumpNumber = index + 1;
            final isSelected = selectedPump == pumpNumber;

            return GestureDetector(
              onTap: () => onPumpSelected(pumpNumber),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.md,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : AppColors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: isSelected ? 2 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.shadow,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.local_gas_station,
                      size: 20,
                      color: isSelected ? AppColors.surface : AppColors.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      '${AppStrings.pump} $pumpNumber',
                      style: AppTextStyles.labelLarge.copyWith(
                        color: isSelected
                            ? AppColors.surface
                            : AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
