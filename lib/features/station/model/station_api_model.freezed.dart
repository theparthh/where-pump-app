// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'station_api_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StationApiModel _$StationApiModelFromJson(Map<String, dynamic> json) {
  return _StationApiModel.fromJson(json);
}

/// @nodoc
mixin _$StationApiModel {
  String get id => throw _privateConstructorUsedError;
  String? get ownerId => throw _privateConstructorUsedError;
  String? get ownerName => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get brand => throw _privateConstructorUsedError;
  String get location => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String? get fullLocation => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  List<String> get fuelTypes => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get openingTime => throw _privateConstructorUsedError;
  String get closingTime => throw _privateConstructorUsedError;
  String? get contactNumber => throw _privateConstructorUsedError;
  double? get distanceKm => throw _privateConstructorUsedError;

  /// Serializes this StationApiModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StationApiModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StationApiModelCopyWith<StationApiModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StationApiModelCopyWith<$Res> {
  factory $StationApiModelCopyWith(
    StationApiModel value,
    $Res Function(StationApiModel) then,
  ) = _$StationApiModelCopyWithImpl<$Res, StationApiModel>;
  @useResult
  $Res call({
    String id,
    String? ownerId,
    String? ownerName,
    String name,
    String brand,
    String location,
    String address,
    String? fullLocation,
    double latitude,
    double longitude,
    List<String> fuelTypes,
    String status,
    String openingTime,
    String closingTime,
    String? contactNumber,
    double? distanceKm,
  });
}

/// @nodoc
class _$StationApiModelCopyWithImpl<$Res, $Val extends StationApiModel>
    implements $StationApiModelCopyWith<$Res> {
  _$StationApiModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StationApiModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ownerId = freezed,
    Object? ownerName = freezed,
    Object? name = null,
    Object? brand = null,
    Object? location = null,
    Object? address = null,
    Object? fullLocation = freezed,
    Object? latitude = null,
    Object? longitude = null,
    Object? fuelTypes = null,
    Object? status = null,
    Object? openingTime = null,
    Object? closingTime = null,
    Object? contactNumber = freezed,
    Object? distanceKm = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            ownerId: freezed == ownerId
                ? _value.ownerId
                : ownerId // ignore: cast_nullable_to_non_nullable
                      as String?,
            ownerName: freezed == ownerName
                ? _value.ownerName
                : ownerName // ignore: cast_nullable_to_non_nullable
                      as String?,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            brand: null == brand
                ? _value.brand
                : brand // ignore: cast_nullable_to_non_nullable
                      as String,
            location: null == location
                ? _value.location
                : location // ignore: cast_nullable_to_non_nullable
                      as String,
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            fullLocation: freezed == fullLocation
                ? _value.fullLocation
                : fullLocation // ignore: cast_nullable_to_non_nullable
                      as String?,
            latitude: null == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double,
            longitude: null == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double,
            fuelTypes: null == fuelTypes
                ? _value.fuelTypes
                : fuelTypes // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            openingTime: null == openingTime
                ? _value.openingTime
                : openingTime // ignore: cast_nullable_to_non_nullable
                      as String,
            closingTime: null == closingTime
                ? _value.closingTime
                : closingTime // ignore: cast_nullable_to_non_nullable
                      as String,
            contactNumber: freezed == contactNumber
                ? _value.contactNumber
                : contactNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
            distanceKm: freezed == distanceKm
                ? _value.distanceKm
                : distanceKm // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StationApiModelImplCopyWith<$Res>
    implements $StationApiModelCopyWith<$Res> {
  factory _$$StationApiModelImplCopyWith(
    _$StationApiModelImpl value,
    $Res Function(_$StationApiModelImpl) then,
  ) = __$$StationApiModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String? ownerId,
    String? ownerName,
    String name,
    String brand,
    String location,
    String address,
    String? fullLocation,
    double latitude,
    double longitude,
    List<String> fuelTypes,
    String status,
    String openingTime,
    String closingTime,
    String? contactNumber,
    double? distanceKm,
  });
}

/// @nodoc
class __$$StationApiModelImplCopyWithImpl<$Res>
    extends _$StationApiModelCopyWithImpl<$Res, _$StationApiModelImpl>
    implements _$$StationApiModelImplCopyWith<$Res> {
  __$$StationApiModelImplCopyWithImpl(
    _$StationApiModelImpl _value,
    $Res Function(_$StationApiModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StationApiModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ownerId = freezed,
    Object? ownerName = freezed,
    Object? name = null,
    Object? brand = null,
    Object? location = null,
    Object? address = null,
    Object? fullLocation = freezed,
    Object? latitude = null,
    Object? longitude = null,
    Object? fuelTypes = null,
    Object? status = null,
    Object? openingTime = null,
    Object? closingTime = null,
    Object? contactNumber = freezed,
    Object? distanceKm = freezed,
  }) {
    return _then(
      _$StationApiModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        ownerId: freezed == ownerId
            ? _value.ownerId
            : ownerId // ignore: cast_nullable_to_non_nullable
                  as String?,
        ownerName: freezed == ownerName
            ? _value.ownerName
            : ownerName // ignore: cast_nullable_to_non_nullable
                  as String?,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        brand: null == brand
            ? _value.brand
            : brand // ignore: cast_nullable_to_non_nullable
                  as String,
        location: null == location
            ? _value.location
            : location // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        fullLocation: freezed == fullLocation
            ? _value.fullLocation
            : fullLocation // ignore: cast_nullable_to_non_nullable
                  as String?,
        latitude: null == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double,
        longitude: null == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double,
        fuelTypes: null == fuelTypes
            ? _value._fuelTypes
            : fuelTypes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        openingTime: null == openingTime
            ? _value.openingTime
            : openingTime // ignore: cast_nullable_to_non_nullable
                  as String,
        closingTime: null == closingTime
            ? _value.closingTime
            : closingTime // ignore: cast_nullable_to_non_nullable
                  as String,
        contactNumber: freezed == contactNumber
            ? _value.contactNumber
            : contactNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
        distanceKm: freezed == distanceKm
            ? _value.distanceKm
            : distanceKm // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StationApiModelImpl implements _StationApiModel {
  const _$StationApiModelImpl({
    this.id = '',
    this.ownerId,
    this.ownerName,
    this.name = '',
    this.brand = '',
    this.location = '',
    this.address = '',
    this.fullLocation,
    this.latitude = 0.0,
    this.longitude = 0.0,
    final List<String> fuelTypes = const [],
    this.status = 'Open',
    this.openingTime = '00:00',
    this.closingTime = '23:59',
    this.contactNumber,
    this.distanceKm,
  }) : _fuelTypes = fuelTypes;

  factory _$StationApiModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$StationApiModelImplFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  final String? ownerId;
  @override
  final String? ownerName;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String brand;
  @override
  @JsonKey()
  final String location;
  @override
  @JsonKey()
  final String address;
  @override
  final String? fullLocation;
  @override
  @JsonKey()
  final double latitude;
  @override
  @JsonKey()
  final double longitude;
  final List<String> _fuelTypes;
  @override
  @JsonKey()
  List<String> get fuelTypes {
    if (_fuelTypes is EqualUnmodifiableListView) return _fuelTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_fuelTypes);
  }

  @override
  @JsonKey()
  final String status;
  @override
  @JsonKey()
  final String openingTime;
  @override
  @JsonKey()
  final String closingTime;
  @override
  final String? contactNumber;
  @override
  final double? distanceKm;

  @override
  String toString() {
    return 'StationApiModel(id: $id, ownerId: $ownerId, ownerName: $ownerName, name: $name, brand: $brand, location: $location, address: $address, fullLocation: $fullLocation, latitude: $latitude, longitude: $longitude, fuelTypes: $fuelTypes, status: $status, openingTime: $openingTime, closingTime: $closingTime, contactNumber: $contactNumber, distanceKm: $distanceKm)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StationApiModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ownerId, ownerId) || other.ownerId == ownerId) &&
            (identical(other.ownerName, ownerName) ||
                other.ownerName == ownerName) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.brand, brand) || other.brand == brand) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.fullLocation, fullLocation) ||
                other.fullLocation == fullLocation) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            const DeepCollectionEquality().equals(
              other._fuelTypes,
              _fuelTypes,
            ) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.openingTime, openingTime) ||
                other.openingTime == openingTime) &&
            (identical(other.closingTime, closingTime) ||
                other.closingTime == closingTime) &&
            (identical(other.contactNumber, contactNumber) ||
                other.contactNumber == contactNumber) &&
            (identical(other.distanceKm, distanceKm) ||
                other.distanceKm == distanceKm));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    ownerId,
    ownerName,
    name,
    brand,
    location,
    address,
    fullLocation,
    latitude,
    longitude,
    const DeepCollectionEquality().hash(_fuelTypes),
    status,
    openingTime,
    closingTime,
    contactNumber,
    distanceKm,
  );

  /// Create a copy of StationApiModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StationApiModelImplCopyWith<_$StationApiModelImpl> get copyWith =>
      __$$StationApiModelImplCopyWithImpl<_$StationApiModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StationApiModelImplToJson(this);
  }
}

abstract class _StationApiModel implements StationApiModel {
  const factory _StationApiModel({
    final String id,
    final String? ownerId,
    final String? ownerName,
    final String name,
    final String brand,
    final String location,
    final String address,
    final String? fullLocation,
    final double latitude,
    final double longitude,
    final List<String> fuelTypes,
    final String status,
    final String openingTime,
    final String closingTime,
    final String? contactNumber,
    final double? distanceKm,
  }) = _$StationApiModelImpl;

  factory _StationApiModel.fromJson(Map<String, dynamic> json) =
      _$StationApiModelImpl.fromJson;

  @override
  String get id;
  @override
  String? get ownerId;
  @override
  String? get ownerName;
  @override
  String get name;
  @override
  String get brand;
  @override
  String get location;
  @override
  String get address;
  @override
  String? get fullLocation;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  List<String> get fuelTypes;
  @override
  String get status;
  @override
  String get openingTime;
  @override
  String get closingTime;
  @override
  String? get contactNumber;
  @override
  double? get distanceKm;

  /// Create a copy of StationApiModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StationApiModelImplCopyWith<_$StationApiModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
