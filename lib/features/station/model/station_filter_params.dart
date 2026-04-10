import 'package:freezed_annotation/freezed_annotation.dart';

part 'station_filter_params.freezed.dart';
part 'station_filter_params.g.dart';

/// Filter parameters for station queries
@freezed
class StationFilterParams with _$StationFilterParams {
  const factory StationFilterParams({
    double? latitude,
    double? longitude,
    @Default(10.0) double radius,
    String? fuelType,
    @Default(0) int page,
    @Default(10) int size,
  }) = _StationFilterParams;

  factory StationFilterParams.fromJson(Map<String, dynamic> json) =>
      _$StationFilterParamsFromJson(json);
}
