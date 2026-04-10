import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../model/station_model.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class StationFuelTypeBadge extends StatelessWidget {
  final FuelType type;

  const StationFuelTypeBadge({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    IconData icon;
    Color color;
    String label;

    switch (type) {
      case FuelType.petrol:
        icon = Icons.local_gas_station;
        color = AppColors.accent;
        label = AppStrings.petrolAvailable;
        break;
      case FuelType.diesel:
        icon = Icons.local_shipping;
        color = AppColors.fuelDiesel;
        label = AppStrings.dieselAvailable;
        break;
      case FuelType.ev:
        icon = Icons.electric_bolt;
        color = AppColors.fuelEV;
        label = AppStrings.evChargingAvailable;
        break;
      case FuelType.powerPetrol:
        icon = Icons.bolt;
        color = AppColors.fuelPowerPetrol;
        label = AppStrings.powerPetrolAvailable;
        break;
      case FuelType.cng:
        icon = Icons.air;
        color = AppColors.fuelDiesel;
        label = 'CNG Available';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: AppSpacing.sm),
          Text(
            label,
            style: AppTextStyles.labelMedium.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
