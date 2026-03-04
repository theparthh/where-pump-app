import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';
import '../../station/model/station_model.dart';
import '../../station/repo/station_repository.dart';
import '../../station/widget/station_card.dart';
import '../widget/fuel_type_chip.dart';
import '../widget/search_bar_widget.dart';
import '../widget/brand_filter_bottom_sheet.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  FuelType? _selectedFuelType;
  StationBrand? _selectedBrand;
  List<StationModel> _stations = [];

  @override
  void initState() {
    super.initState();
    _loadStations();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadStations() {
    setState(() {
      _stations = StationRepository.getDummyStations();
    });
  }

  void _handleSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _stations = StationRepository.filterByFuelTypeAndBrand(
          _selectedFuelType,
          _selectedBrand,
        );
      } else {
        final searchResults = StationRepository.searchStations(query);
        _stations = searchResults.where((station) {
          final matchesFuelType = _selectedFuelType == null ||
              station.fuelTypes.contains(_selectedFuelType);
          final matchesBrand = _selectedBrand == null ||
              station.brand == _selectedBrand;
          return matchesFuelType && matchesBrand;
        }).toList();
      }
    });
  }

  void _handleFilterByFuelType(FuelType? fuelType) {
    setState(() {
      _selectedFuelType = fuelType;
      _stations = StationRepository.filterByFuelTypeAndBrand(
        fuelType,
        _selectedBrand,
      );
    });
  }

  void _handleFilterByBrand(StationBrand? brand) {
    setState(() {
      _selectedBrand = brand;
      _stations = StationRepository.filterByFuelTypeAndBrand(
        _selectedFuelType,
        brand,
      );
    });
  }

  void _showBrandFilter() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BrandFilterBottomSheet(
        selectedBrand: _selectedBrand,
        onBrandSelected: _handleFilterByBrand,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenPadding = AppSpacing.responsiveScreenPadding(context);
    
    return GestureDetector(
      onTap: () {
        // Unfocus the search field when tapping anywhere on the screen
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.all(screenPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppStrings.findFuelStations,
                                style: AppTextStyles.h2Responsive(context),
                              ),
                              SizedBox(height: AppSpacing.responsiveXs(context)),
                              Text(
                                AppStrings.gujaratIndia,
                                style: AppTextStyles.bodyMediumResponsive(context).copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: _selectedBrand != null
                                ? AppColors.primary
                                : AppColors.surface,
                            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                            border: Border.all(
                              color: _selectedBrand != null
                                  ? AppColors.primary
                                  : AppColors.border,
                            ),
                          ),
                          child: IconButton(
                            icon: Icon(
                              Icons.filter_list_rounded,
                              color: _selectedBrand != null
                                  ? AppColors.secondary
                                  : AppColors.textPrimary,
                            ),
                            onPressed: _showBrandFilter,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.responsiveLg(context)),
                    SearchBarWidget(
                      controller: _searchController,
                      onChanged: _handleSearch,
                    ),
                    SizedBox(height: AppSpacing.responsiveLg(context)),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          FuelTypeChip(
                            label: AppStrings.all,
                            isSelected: _selectedFuelType == null,
                            onTap: () => _handleFilterByFuelType(null),
                          ),
                          SizedBox(width: AppSpacing.responsiveSm(context)),
                          FuelTypeChip(
                            label: AppStrings.petrol,
                            icon: Icons.local_gas_station,
                            isSelected: _selectedFuelType == FuelType.petrol,
                            onTap: () => _handleFilterByFuelType(FuelType.petrol),
                          ),
                          SizedBox(width: AppSpacing.responsiveSm(context)),
                          FuelTypeChip(
                            label: AppStrings.diesel,
                            icon: Icons.local_shipping,
                            isSelected: _selectedFuelType == FuelType.diesel,
                            onTap: () => _handleFilterByFuelType(FuelType.diesel),
                          ),
                          SizedBox(width: AppSpacing.responsiveSm(context)),
                          FuelTypeChip(
                            label: AppStrings.powerPetrol,
                            icon: Icons.bolt,
                            isSelected: _selectedFuelType == FuelType.powerPetrol,
                            onTap: () =>
                                _handleFilterByFuelType(FuelType.powerPetrol),
                          ),
                          SizedBox(width: AppSpacing.responsiveSm(context)),
                          FuelTypeChip(
                            label: AppStrings.ev,
                            icon: Icons.electric_bolt,
                            isSelected: _selectedFuelType == FuelType.ev,
                            onTap: () => _handleFilterByFuelType(FuelType.ev),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _stations.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off,
                              size: context.responsiveFontSize(64),
                              color: AppColors.textTertiary,
                            ),
                            SizedBox(height: AppSpacing.responsiveMd(context)),
                            Text(
                              AppStrings.noStationsFound,
                              style: AppTextStyles.bodyLargeResponsive(context).copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.symmetric(
                          horizontal: screenPadding,
                        ),
                        itemCount: _stations.length,
                        itemBuilder: (context, index) {
                          return StationCard(
                            station: _stations[index],
                            onTap: () {
                              Navigator.of(
                                context,
                                rootNavigator: true,
                              ).pushNamed(
                                '/station-details',
                                arguments: _stations[index],
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
