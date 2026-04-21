import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';
import '../../station/model/station_model.dart';

class BrandFilterBottomSheet extends StatefulWidget {
  final StationBrand? selectedBrand;
  final Function(StationBrand?) onBrandSelected;

  const BrandFilterBottomSheet({
    super.key,
    required this.selectedBrand,
    required this.onBrandSelected,
  });

  @override
  State<BrandFilterBottomSheet> createState() => _BrandFilterBottomSheetState();
}

class _BrandFilterBottomSheetState extends State<BrandFilterBottomSheet> {
  StationBrand? _tempSelectedBrand;

  @override
  void initState() {
    super.initState();
    _tempSelectedBrand = widget.selectedBrand;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppSpacing.radiusXl),
          topRight: Radius.circular(AppSpacing.radiusXl),
        ),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.only(top: AppSpacing.md),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.textTertiary.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Filter by Brand', style: AppTextStyles.h3),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        _tempSelectedBrand = null;
                      });
                    },
                    child: Text(
                      'Clear',
                      style: AppTextStyles.labelLarge.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            // Brand list
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
                child: Column(
                  children: [
                    _buildBrandOption(null, 'All Brands', Icons.grid_view_rounded),
                    ...StationBrand.values.map((brand) {
                      return _buildBrandOption(
                        brand,
                        _getBrandName(brand),
                        Icons.local_gas_station_rounded,
                      );
                    }),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            // Apply button
            Padding(
              padding: const EdgeInsets.all(AppSpacing.screenPadding),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    widget.onBrandSelected(_tempSelectedBrand);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.secondary,
                    padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                  ),
                  child: Text(
                    'Apply Filter',
                    style: AppTextStyles.labelLarge.copyWith(
                      color: AppColors.secondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }

  Widget _buildBrandOption(StationBrand? brand, String name, IconData icon) {
    final isSelected = _tempSelectedBrand == brand;
    final brandColor = brand != null ? _getBrandColor(brand) : AppColors.primary;

    return GestureDetector(
      onTap: () {
        setState(() {
          _tempSelectedBrand = brand;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withValues(alpha: 0.1)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                border: Border.all(color: AppColors.border.withValues(alpha: 0.3)),
              ),
              padding: const EdgeInsets.all(6),
              child: brand != null
                  ? Image.asset(
                      _getBrandLogo(brand),
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(
                          icon,
                          color: brandColor,
                          size: 24,
                        );
                      },
                    )
                  : Icon(
                      icon,
                      color: brandColor,
                      size: 24,
                    ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                name,
                style: AppTextStyles.bodyLarge.copyWith(
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color: isSelected ? AppColors.primary : AppColors.textPrimary,
                ),
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: AppColors.primary,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

  String _getBrandName(StationBrand brand) {
    switch (brand) {
      case StationBrand.nayara:
        return 'Nayara Energy';
      case StationBrand.shell:
        return 'Shell';
      case StationBrand.hp:
        return 'HP';
      case StationBrand.indian:
        return 'Indian Oil';
      case StationBrand.reliance:
        return 'Reliance';
      case StationBrand.other:
        return 'Other';
    }
  }

  String _getBrandLogo(StationBrand brand) {
    switch (brand) {
      case StationBrand.nayara:
        return 'assets/Logo_Nayara_Energy.jpg';
      case StationBrand.shell:
        return 'assets/Shell_Logo.jpg';
      case StationBrand.hp:
        return 'assets/HP_Logo.png';
      case StationBrand.indian:
        return 'assets/Indian_Oil.png';
      case StationBrand.reliance:
        return 'assets/Reliance_Petroleum_Logo.png';
      case StationBrand.other:
        return '';
    }
  }

  Color _getBrandColor(StationBrand brand) {
    switch (brand) {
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
