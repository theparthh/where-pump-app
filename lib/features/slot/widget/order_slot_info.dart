import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../model/slot_model.dart';
import 'slot_badge.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class OrderSlotInfo extends StatelessWidget {
  final SlotModel slot;

  const OrderSlotInfo({super.key, required this.slot});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.bookedTimeSlot, style: AppTextStyles.h4),
        const SizedBox(height: AppSpacing.md),
        SlotBadge(
          startTime: slot.startTime,
          endTime: slot.endTime,
          pumpNumber: slot.pumpNumber,
        ),
      ],
    );
  }
}
