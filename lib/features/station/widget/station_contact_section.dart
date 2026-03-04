import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import 'station_info_row.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';

class StationContactSection extends StatelessWidget {
  final String phone;

  const StationContactSection({super.key, required this.phone});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppStrings.contactInfo, style: AppTextStyles.h4),
        const SizedBox(height: AppSpacing.md),
        StationInfoRow(icon: Icons.phone, text: phone),
      ],
    );
  }
}
