// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'station_api_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StationApiModelImpl _$$StationApiModelImplFromJson(
  Map<String, dynamic> json,
) => _$StationApiModelImpl(
  id: json['id'] as String? ?? '',
  ownerId: json['ownerId'] as String?,
  ownerName: json['ownerName'] as String?,
  name: json['name'] as String? ?? '',
  brand: json['brand'] as String? ?? '',
  location: json['location'] as String? ?? '',
  address: json['address'] as String? ?? '',
  fullLocation: json['fullLocation'] as String?,
  latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
  longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
  fuelTypes:
      (json['fuelTypes'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  status: json['status'] as String? ?? 'Open',
  openingTime: json['openingTime'] as String? ?? '00:00',
  closingTime: json['closingTime'] as String? ?? '23:59',
  contactNumber: json['contactNumber'] as String?,
  distanceKm: (json['distanceKm'] as num?)?.toDouble(),
);

Map<String, dynamic> _$$StationApiModelImplToJson(
  _$StationApiModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'ownerId': instance.ownerId,
  'ownerName': instance.ownerName,
  'name': instance.name,
  'brand': instance.brand,
  'location': instance.location,
  'address': instance.address,
  'fullLocation': instance.fullLocation,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'fuelTypes': instance.fuelTypes,
  'status': instance.status,
  'openingTime': instance.openingTime,
  'closingTime': instance.closingTime,
  'contactNumber': instance.contactNumber,
  'distanceKm': instance.distanceKm,
};
