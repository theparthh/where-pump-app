import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../model/station_model.dart';
import 'station_info_row.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class StationInfoSection extends StatelessWidget {
  final StationModel station;

  const StationInfoSection({super.key, required this.station});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppStrings.location,
          style: AppTextStyles.h4.copyWith(color: AppColors.textPrimary),
        ),
        const SizedBox(height: AppSpacing.md),
        StationInfoRow(icon: Icons.location_on, text: station.address),
        const SizedBox(height: AppSpacing.sm),
        StationInfoRow(
          icon: Icons.location_city,
          text: '${station.area}, ${station.city}',
        ),
        const SizedBox(height: AppSpacing.md),
        Text(
          AppStrings.timings,
          style: AppTextStyles.h4.copyWith(color: AppColors.textPrimary),
        ),
        const SizedBox(height: AppSpacing.md),
        StationInfoRow(icon: Icons.access_time, text: station.timings),
      ],
    );
  }
}
