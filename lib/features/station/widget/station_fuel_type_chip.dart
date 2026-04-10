import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../model/station_model.dart';

class StationFuelTypeChip extends StatelessWidget {
  final FuelType type;

  const StationFuelTypeChip({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    String label;
    Color color;
    IconData icon;

    switch (type) {
      case FuelType.petrol:
        label = AppStrings.petrol;
        color = AppColors.fuelPetrol;
        icon = Icons.local_gas_station_rounded;
        break;
      case FuelType.diesel:
        label = AppStrings.diesel;
        color = AppColors.fuelDiesel;
        icon = Icons.local_shipping_rounded;
        break;
      case FuelType.ev:
        label = AppStrings.ev;
        color = AppColors.fuelEV;
        icon = Icons.electric_bolt_rounded;
        break;
      case FuelType.powerPetrol:
        label = AppStrings.powerPetrol;
        color = AppColors.fuelPowerPetrol;
        icon = Icons.bolt_rounded;
        break;
      case FuelType.cng:
        label = 'CNG';
        color = AppColors.fuelDiesel;
        icon = Icons.air_rounded;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withValues(alpha: 0.12),
            color.withValues(alpha: 0.06),
          ],
        ),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.25), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}
