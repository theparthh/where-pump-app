import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/station_filter_params.dart';
import '../model/station_model.dart';
import '../repo/station_api_repository.dart';
import '../state/station_state.dart';

final stationRepoProvider = Provider<IStationRepo>((_) => StationApiRepository());

final stationControllerProvider =
    StateNotifierProvider.autoDispose<StationController, StationState>(
  (ref) => StationController(ref.read(stationRepoProvider)),
);

class StationController extends StateNotifier<StationState> {
  final IStationRepo _repo;
  StationFilterParams _currentFilter = const StationFilterParams();

  StationController(this._repo) : super(const StationState());

  /// Load stations without location filtering
  Future<void> loadStations({
    String? fuelType,
    bool refresh = false,
  }) async {
    if (state.isLoading) return;

    _currentFilter = StationFilterParams(
      fuelType: fuelType,
      page: refresh ? 0 : _currentFilter.page,
      size: _currentFilter.size,
    );

    state = state.copyWith(
      status: StationStatus.loading,
      stations: refresh ? [] : state.stations,
      page: _currentFilter.page,
    );

    print('🔍 Loading stations - Page: ${_currentFilter.page}, Size: ${_currentFilter.size}${fuelType != null ? ", FuelType: $fuelType" : ""}');

    final result = await _repo.getStations(
      fuelType: _currentFilter.fuelType,
      page: _currentFilter.page,
      size: _currentFilter.size,
    );

    result.fold(
      (e) {
        print('❌ Error loading stations: ${e.message}');
        state = state.copyWith(
          status: StationStatus.failure,
          errorMessage: e.message.isNotEmpty ? e.message : 'Failed to load stations',
        );
      },
      (data) {
        print('✅ Received data with keys: ${data.keys.toList()}');
        final newStations = parseStationList(data)
            .map(StationModel.fromApi)
            .toList();
        
        final isLast = data['last'] as bool? ?? true;
        final totalElements = data['totalElements'] as int? ?? 0;
        final totalPages = data['totalPages'] as int? ?? 0;
        
        print('📊 Parsed ${newStations.length} stations');
        print('📄 Page: ${_currentFilter.page}, Total Elements: $totalElements, Total Pages: $totalPages, Last: $isLast');
        
        state = state.copyWith(
          status: StationStatus.success,
          stations: refresh
              ? newStations
              : [...state.stations, ...newStations],
          page: _currentFilter.page + 1,
          hasMore: !isLast && newStations.isNotEmpty,
        );
        _currentFilter = _currentFilter.copyWith(page: _currentFilter.page + 1);
      },
    );
  }

  /// Load more stations (pagination)
  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoading) return;

    await loadStations(
      fuelType: _currentFilter.fuelType,
      refresh: false,
    );
  }
}
