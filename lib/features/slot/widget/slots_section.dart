import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../model/slot_model.dart';
import 'slot_grid.dart';
import 'slot_legend.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class SlotsSection extends StatelessWidget {
  final List<SlotModel> slots;
  final SlotModel? selectedSlot;
  final Function(SlotModel) onSlotSelected;

  const SlotsSection({
    super.key,
    required this.slots,
    required this.selectedSlot,
    required this.onSlotSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(AppStrings.availableSlots, style: AppTextStyles.h4),
            Text(
              '${slots.where((s) => !s.isBooked).length} ${AppStrings.availableSlots.toLowerCase()}',
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.success),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        const SlotLegend(),
        const SizedBox(height: AppSpacing.md),
        SlotGrid(
          slots: slots,
          selectedSlot: selectedSlot,
          onSlotSelected: onSlotSelected,
        ),
      ],
    );
  }
}
