import 'package:freezed_annotation/freezed_annotation.dart';

part 'station_api_model.freezed.dart';
part 'station_api_model.g.dart';

/// API response model for a station from the backend
@freezed
class StationApiModel with _$StationApiModel {
  const factory StationApiModel({
    @Default('') String id,
    String? ownerId,
    String? ownerName,
    @Default('') String name,
    @Default('') String brand,
    @Default('') String location,
    @Default('') String address,
    String? fullLocation,
    @Default(0.0) double latitude,
    @Default(0.0) double longitude,
    @Default([]) List<String> fuelTypes,
    @Default('Open') String status,
    @Default('00:00') String openingTime,
    @Default('23:59') String closingTime,
    String? contactNumber,
    double? distanceKm,
  }) = _StationApiModel;

  factory StationApiModel.fromJson(Map<String, dynamic> json) =>
      _$StationApiModelFromJson(json);
}
