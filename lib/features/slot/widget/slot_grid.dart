import 'package:flutter/material.dart';
import '../model/slot_model.dart';
import 'slot_chip.dart';
import '../../common/theme/app_spacing.dart';

class SlotGrid extends StatelessWidget {
  final List<SlotModel> slots;
  final SlotModel? selectedSlot;
  final Function(SlotModel) onSlotSelected;

  const SlotGrid({
    super.key,
    required this.slots,
    this.selectedSlot,
    required this.onSlotSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: AppSpacing.sm,
        mainAxisSpacing: AppSpacing.sm,
        childAspectRatio: 2.2,
      ),
      itemCount: slots.length,
      itemBuilder: (context, index) {
        final slot = slots[index];
        final isSelected = selectedSlot?.id == slot.id;

        return SlotChip(
          time: slot.startTime,
          isSelected: isSelected,
          isBooked: slot.isBooked,
          onTap: () => onSlotSelected(slot),
        );
      },
    );
  }
}
