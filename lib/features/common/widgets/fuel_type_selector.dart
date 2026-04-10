import 'package:flutter/material.dart';
import '../../station/model/station_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_text_styles.dart';

class FuelTypeSelector extends StatelessWidget {
  final List<FuelType> fuelTypes;
  final FuelType? selectedFuelType;
  final Function(FuelType) onFuelTypeSelected;

  const FuelTypeSelector({
    super.key,
    required this.fuelTypes,
    required this.selectedFuelType,
    required this.onFuelTypeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: fuelTypes.map((type) {
        final isSelected = selectedFuelType == type;
        return GestureDetector(
          onTap: () => onFuelTypeSelected(type),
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
                width: 2,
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
                  _getFuelIcon(type),
                  color: isSelected ? AppColors.surface : AppColors.textPrimary,
                  size: 24,
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  _getFuelLabel(type),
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
      }).toList(),
    );
  }

  IconData _getFuelIcon(FuelType type) {
    switch (type) {
      case FuelType.petrol:
        return Icons.local_gas_station;
      case FuelType.diesel:
        return Icons.local_shipping;
      case FuelType.ev:
        return Icons.electric_bolt;
      case FuelType.powerPetrol:
        return Icons.bolt;
      case FuelType.cng:
        return Icons.air;
    }
  }

  String _getFuelLabel(FuelType type) {
    switch (type) {
      case FuelType.petrol:
        return 'Petrol';
      case FuelType.diesel:
        return 'Diesel';
      case FuelType.ev:
        return 'EV Charging';
      case FuelType.powerPetrol:
        return 'Power Petrol';
      case FuelType.cng:
        return 'CNG';
    }
  }
}
