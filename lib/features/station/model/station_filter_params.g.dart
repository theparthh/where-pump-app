// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'station_filter_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StationFilterParamsImpl _$$StationFilterParamsImplFromJson(
  Map<String, dynamic> json,
) => _$StationFilterParamsImpl(
  latitude: (json['latitude'] as num?)?.toDouble(),
  longitude: (json['longitude'] as num?)?.toDouble(),
  radius: (json['radius'] as num?)?.toDouble() ?? 10.0,
  fuelType: json['fuelType'] as String?,
  page: (json['page'] as num?)?.toInt() ?? 0,
  size: (json['size'] as num?)?.toInt() ?? 10,
);

Map<String, dynamic> _$$StationFilterParamsImplToJson(
  _$StationFilterParamsImpl instance,
) => <String, dynamic>{
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'radius': instance.radius,
  'fuelType': instance.fuelType,
  'page': instance.page,
  'size': instance.size,
};
