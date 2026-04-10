import 'package:flutter/material.dart';
import 'slot_legend_item.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_spacing.dart';

class SlotLegend extends StatelessWidget {
  const SlotLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SlotLegendItem(
          color: AppColors.primary,
          borderColor: AppColors.primary,
          label: 'Selected',
        ),
        const SizedBox(width: AppSpacing.md),
        SlotLegendItem(
          color: Colors.grey.shade200,
          borderColor: Colors.grey.shade300,
          label: 'Booked',
        ),
      ],
    );
  }
}
