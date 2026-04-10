import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../model/station_model.dart';
import '../widget/station_details_header.dart';
import '../widget/station_info_section.dart';
import '../widget/station_fuel_types_section.dart';
import '../widget/station_contact_section.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/widgets/custom_button.dart';

class StationDetailsScreen extends StatelessWidget {
  final StationModel station;

  const StationDetailsScreen({super.key, required this.station});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        title: Text(
          AppStrings.stationDetails,
          style: TextStyle(
            color: AppColors.secondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.secondary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            StationDetailsHeader(station: station),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StationInfoSection(station: station),
                  const SizedBox(height: AppSpacing.lg),
                  StationFuelTypesSection(fuelTypes: station.fuelTypes),
                  const SizedBox(height: AppSpacing.lg),
                  StationContactSection(phone: station.phone),
                  const SizedBox(height: AppSpacing.xxl),
                  CustomButton(
                    text: AppStrings.bookSlotAndOrder,
                    icon: Icons.calendar_today,
                    onPressed: () {
                      Navigator.of(
                        context,
                        rootNavigator: true,
                      ).pushNamed('/slot-selection', arguments: station);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  CustomButton(
                    text: AppStrings.openInGoogleMaps,
                    icon: Icons.map,
                    variant: ButtonVariant.outline,
                    onPressed: () => _openInMaps(context),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Future<void> _openInMaps(BuildContext context) async {
    // Open station location in Google Maps
    final googleMapsUrl = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${station.latitude},${station.longitude}',
    );
    
    try {
      // Launch URL directly - it will open in Maps app if available, otherwise browser
      await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication);
    } catch (e) {
      // Handle any errors
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Unable to open maps: ${e.toString()}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }
}
