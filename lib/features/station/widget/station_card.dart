import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../model/station_model.dart';
import '../../../core/constants/app_colors.dart';
import 'station_status_badge.dart';
import 'station_fuel_type_chip.dart';

class StationCard extends StatelessWidget {
  final StationModel station;
  final VoidCallback onTap;

  const StationCard({super.key, required this.station, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          splashColor: AppColors.primary.withValues(alpha: 0.1),
          highlightColor: AppColors.primary.withValues(alpha: 0.05),
          child: Ink(
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.cardShadow,
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row - Brand + Status
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: _getBrandColor(),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          station.brandName,
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textWhite,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const Spacer(),
                      StationStatusBadge(isOpen: station.isOpen),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Station Name
                  Text(
                    station.name,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      height: 1.3,
                      letterSpacing: -0.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),

                  // Location with Icon
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.location_on_rounded,
                          size: 16,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          station.address,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Divider
                  Container(
                    height: 1,
                    color: AppColors.cardDivider,
                  ),
                  const SizedBox(height: 12),

                  // Fuel Types
                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: station.fuelTypes.map((type) {
                      return StationFuelTypeChip(type: type);
                    }).toList(),
                  ),
                  const SizedBox(height: 12),

                  // Bottom Row - Timing + Rating
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.success.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.access_time_rounded,
                              size: 14,
                              color: AppColors.success,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              station.timings,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: AppColors.success,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      // Container(
                      //   padding: const EdgeInsets.symmetric(
                      //     horizontal: 10,
                      //     vertical: 6,
                      //   ),
                      //   decoration: BoxDecoration(
                      //     color: AppColors.ratingBackground,
                      //     borderRadius: BorderRadius.circular(8),
                      //     border: Border.all(
                      //       color: AppColors.ratingBorder,
                      //       width: 1,
                      //     ),
                      //   ),
                      //   child: Row(
                      //     mainAxisSize: MainAxisSize.min,
                      //     children: [
                      //       const Icon(
                      //         Icons.star_rounded,
                      //         size: 16,
                      //         color: AppColors.ratingIcon,
                      //       ),
                      //       const SizedBox(width: 4),
                      //       Text(
                      //         station.rating.toStringAsFixed(1),
                      //         style: GoogleFonts.poppins(
                      //           fontSize: 13,
                      //           fontWeight: FontWeight.w700,
                      //           color: AppColors.ratingText,
                      //         ),
                      //       ),
                      //     ],
                      //   ),
                      // ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getBrandColor() {
    switch (station.brand) {
      case StationBrand.nayara:
        return AppColors.brandNayara;
      case StationBrand.shell:
        return AppColors.brandShell;
      case StationBrand.hp:
        return AppColors.brandHP;
      case StationBrand.indian:
        return AppColors.brandIndian;
      case StationBrand.reliance:
        return AppColors.brandReliance;
      case StationBrand.other:
        return AppColors.primary;
    }
  }
}
