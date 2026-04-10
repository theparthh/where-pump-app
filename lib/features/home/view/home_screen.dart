import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';
import '../../station/controller/station_controller.dart';
import '../../station/model/station_model.dart';
import '../../station/state/station_state.dart';
import '../../station/widget/station_card.dart';
import '../widget/fuel_type_chip.dart';
import '../widget/search_bar_widget.dart';
import '../widget/brand_filter_bottom_sheet.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  FuelType? _selectedFuelType;
  StationBrand? _selectedBrand;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadStations());
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.9) {
      // Load more when 90% scrolled
      ref.read(stationControllerProvider.notifier).loadMore();
    }
  }

  void _loadStations({bool refresh = false}) {
    // Load all stations without fuel type filter - we'll filter on client side
    ref.read(stationControllerProvider.notifier).loadStations(
          fuelType: null,
          refresh: refresh,
        );
  }

  String? _fuelTypeApiString(FuelType? type) {
    if (type == null) return null;
    switch (type) {
      case FuelType.petrol:
        return 'Petrol';
      case FuelType.diesel:
        return 'Diesel';
      case FuelType.cng:
        return 'CNG';
      case FuelType.powerPetrol:
        return 'Power';
      case FuelType.ev:
        return 'Power';
    }
  }

  void _handleFilterByFuelType(FuelType? fuelType) {
    setState(() => _selectedFuelType = fuelType);
    // No need to reload - filtering happens client-side
  }

  void _showBrandFilter() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BrandFilterBottomSheet(
        selectedBrand: _selectedBrand,
        onBrandSelected: (brand) {
          setState(() => _selectedBrand = brand);
          // No need to reload - filtering happens client-side
        },
      ),
    );
  }

  List<StationModel> _filterLocally(List<StationModel> stations) {
    final query = _searchController.text.toLowerCase().trim();
    
    return stations.where((station) {
      // Search filter - match in name, area, city, address, or full location
      final matchesSearch = query.isEmpty ||
          station.name.toLowerCase().contains(query) ||
          station.area.toLowerCase().contains(query) ||
          station.city.toLowerCase().contains(query) ||
          station.address.toLowerCase().contains(query) ||
          (station.fullLocation?.toLowerCase().contains(query) ?? false);
      
      // Brand filter
      final matchesBrand = _selectedBrand == null || station.brand == _selectedBrand;
      
      // Fuel type filter
      final matchesFuelType = _selectedFuelType == null || 
          station.fuelTypes.contains(_selectedFuelType);
      
      return matchesSearch && matchesBrand && matchesFuelType;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final stationState = ref.watch(stationControllerProvider);

    // Show error toast
    ref.listen<StationState>(stationControllerProvider, (_, next) {
      if (next.isFailure && next.errorMessage != null) {
        Fluttertoast.showToast(
          msg: next.errorMessage!,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    });

    final screenPadding = AppSpacing.responsiveScreenPadding(context);
    final displayedStations = _filterLocally(stationState.stations);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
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
                              Text(AppStrings.findFuelStations,
                                  style: AppTextStyles.h2Responsive(context)),
                              SizedBox(
                                  height: AppSpacing.responsiveXs(context)),
                              Text(
                                AppStrings.gujaratIndia,
                                style: AppTextStyles.bodyMediumResponsive(
                                        context)
                                    .copyWith(color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: _selectedBrand != null
                                ? AppColors.primary
                                : AppColors.surface,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusSm),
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
                      onChanged: (_) => setState(() {}),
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
                            onTap: () =>
                                _handleFilterByFuelType(FuelType.petrol),
                          ),
                          SizedBox(width: AppSpacing.responsiveSm(context)),
                          FuelTypeChip(
                            label: AppStrings.diesel,
                            icon: Icons.local_shipping,
                            isSelected: _selectedFuelType == FuelType.diesel,
                            onTap: () =>
                                _handleFilterByFuelType(FuelType.diesel),
                          ),
                          SizedBox(width: AppSpacing.responsiveSm(context)),
                          FuelTypeChip(
                            label: AppStrings.powerPetrol,
                            icon: Icons.bolt,
                            isSelected:
                                _selectedFuelType == FuelType.powerPetrol,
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
                child: stationState.isLoading && stationState.stations.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : displayedStations.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.search_off,
                                    size: context.responsiveFontSize(64),
                                    color: AppColors.textTertiary),
                                SizedBox(
                                    height: AppSpacing.responsiveMd(context)),
                                Text(
                                  AppStrings.noStationsFound,
                                  style: AppTextStyles.bodyLargeResponsive(
                                          context)
                                      .copyWith(
                                          color: AppColors.textSecondary),
                                ),
                                SizedBox(
                                    height: AppSpacing.responsiveMd(context)),
                                TextButton.icon(
                                  onPressed: () => _loadStations(refresh: true),
                                  icon: const Icon(Icons.refresh),
                                  label: const Text('Retry'),
                                ),
                              ],
                            ),
                          )
                        : RefreshIndicator(
                            onRefresh: () async =>
                                _loadStations(refresh: true),
                            child: ListView.builder(
                              controller: _scrollController,
                              padding: EdgeInsets.symmetric(
                                  horizontal: screenPadding),
                              itemCount: displayedStations.length + (stationState.hasMore ? 1 : 0),
                              itemBuilder: (context, index) {
                                if (index == displayedStations.length) {
                                  // Loading indicator at bottom
                                  return const Padding(
                                    padding: EdgeInsets.all(AppSpacing.lg),
                                    child: Center(
                                      child: CircularProgressIndicator(),
                                    ),
                                  );
                                }
                                return StationCard(
                                  station: displayedStations[index],
                                  onTap: () {
                                    Navigator.of(context, rootNavigator: true)
                                        .pushNamed('/station-details',
                                            arguments:
                                                displayedStations[index]);
                                  },
                                );
                              },
                            ),
                          ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
