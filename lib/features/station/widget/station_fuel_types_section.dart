import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../model/station_model.dart';
import 'station_fuel_type_badge.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class StationFuelTypesSection extends StatelessWidget {
  final List<FuelType> fuelTypes;

  const StationFuelTypesSection({super.key, required this.fuelTypes});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.availableFuelTypes,
          style: AppTextStyles.h4.copyWith(color: AppColors.textPrimary),
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: fuelTypes.map((type) {
            return StationFuelTypeBadge(type: type);
          }).toList(),
        ),
      ],
    );
  }
}
