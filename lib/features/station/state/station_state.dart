import '../model/station_model.dart';

enum StationStatus { initial, loading, success, failure }

class StationState {
  final StationStatus status;
  final List<StationModel> stations;
  final String? errorMessage;
  final int page;
  final bool hasMore;

  const StationState({
    this.status = StationStatus.initial,
    this.stations = const [],
    this.errorMessage,
    this.page = 0,
    this.hasMore = true,
  });

  bool get isLoading => status == StationStatus.loading;
  bool get isSuccess => status == StationStatus.success;
  bool get isFailure => status == StationStatus.failure;

  StationState copyWith({
    StationStatus? status,
    List<StationModel>? stations,
    String? errorMessage,
    int? page,
    bool? hasMore,
  }) {
    return StationState(
      status: status ?? this.status,
      stations: stations ?? this.stations,
      errorMessage: errorMessage ?? this.errorMessage,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
