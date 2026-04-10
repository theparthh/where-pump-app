// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'station_filter_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StationFilterParams _$StationFilterParamsFromJson(Map<String, dynamic> json) {
  return _StationFilterParams.fromJson(json);
}

/// @nodoc
mixin _$StationFilterParams {
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError;
  double get radius => throw _privateConstructorUsedError;
  String? get fuelType => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get size => throw _privateConstructorUsedError;

  /// Serializes this StationFilterParams to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StationFilterParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StationFilterParamsCopyWith<StationFilterParams> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StationFilterParamsCopyWith<$Res> {
  factory $StationFilterParamsCopyWith(
    StationFilterParams value,
    $Res Function(StationFilterParams) then,
  ) = _$StationFilterParamsCopyWithImpl<$Res, StationFilterParams>;
  @useResult
  $Res call({
    double? latitude,
    double? longitude,
    double radius,
    String? fuelType,
    int page,
    int size,
  });
}

/// @nodoc
class _$StationFilterParamsCopyWithImpl<$Res, $Val extends StationFilterParams>
    implements $StationFilterParamsCopyWith<$Res> {
  _$StationFilterParamsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StationFilterParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? radius = null,
    Object? fuelType = freezed,
    Object? page = null,
    Object? size = null,
  }) {
    return _then(
      _value.copyWith(
            latitude: freezed == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            longitude: freezed == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double?,
            radius: null == radius
                ? _value.radius
                : radius // ignore: cast_nullable_to_non_nullable
                      as double,
            fuelType: freezed == fuelType
                ? _value.fuelType
                : fuelType // ignore: cast_nullable_to_non_nullable
                      as String?,
            page: null == page
                ? _value.page
                : page // ignore: cast_nullable_to_non_nullable
                      as int,
            size: null == size
                ? _value.size
                : size // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StationFilterParamsImplCopyWith<$Res>
    implements $StationFilterParamsCopyWith<$Res> {
  factory _$$StationFilterParamsImplCopyWith(
    _$StationFilterParamsImpl value,
    $Res Function(_$StationFilterParamsImpl) then,
  ) = __$$StationFilterParamsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double? latitude,
    double? longitude,
    double radius,
    String? fuelType,
    int page,
    int size,
  });
}

/// @nodoc
class __$$StationFilterParamsImplCopyWithImpl<$Res>
    extends _$StationFilterParamsCopyWithImpl<$Res, _$StationFilterParamsImpl>
    implements _$$StationFilterParamsImplCopyWith<$Res> {
  __$$StationFilterParamsImplCopyWithImpl(
    _$StationFilterParamsImpl _value,
    $Res Function(_$StationFilterParamsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StationFilterParams
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? radius = null,
    Object? fuelType = freezed,
    Object? page = null,
    Object? size = null,
  }) {
    return _then(
      _$StationFilterParamsImpl(
        latitude: freezed == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        longitude: freezed == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double?,
        radius: null == radius
            ? _value.radius
            : radius // ignore: cast_nullable_to_non_nullable
                  as double,
        fuelType: freezed == fuelType
            ? _value.fuelType
            : fuelType // ignore: cast_nullable_to_non_nullable
                  as String?,
        page: null == page
            ? _value.page
            : page // ignore: cast_nullable_to_non_nullable
                  as int,
        size: null == size
            ? _value.size
            : size // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StationFilterParamsImpl implements _StationFilterParams {
  const _$StationFilterParamsImpl({
    this.latitude,
    this.longitude,
    this.radius = 10.0,
    this.fuelType,
    this.page = 0,
    this.size = 10,
  });

  factory _$StationFilterParamsImpl.fromJson(Map<String, dynamic> json) =>
      _$$StationFilterParamsImplFromJson(json);

  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  @JsonKey()
  final double radius;
  @override
  final String? fuelType;
  @override
  @JsonKey()
  final int page;
  @override
  @JsonKey()
  final int size;

  @override
  String toString() {
    return 'StationFilterParams(latitude: $latitude, longitude: $longitude, radius: $radius, fuelType: $fuelType, page: $page, size: $size)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StationFilterParamsImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.radius, radius) || other.radius == radius) &&
            (identical(other.fuelType, fuelType) ||
                other.fuelType == fuelType) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.size, size) || other.size == size));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    latitude,
    longitude,
    radius,
    fuelType,
    page,
    size,
  );

  /// Create a copy of StationFilterParams
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StationFilterParamsImplCopyWith<_$StationFilterParamsImpl> get copyWith =>
      __$$StationFilterParamsImplCopyWithImpl<_$StationFilterParamsImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StationFilterParamsImplToJson(this);
  }
}

abstract class _StationFilterParams implements StationFilterParams {
  const factory _StationFilterParams({
    final double? latitude,
    final double? longitude,
    final double radius,
    final String? fuelType,
    final int page,
    final int size,
  }) = _$StationFilterParamsImpl;

  factory _StationFilterParams.fromJson(Map<String, dynamic> json) =
      _$StationFilterParamsImpl.fromJson;

  @override
  double? get latitude;
  @override
  double? get longitude;
  @override
  double get radius;
  @override
  String? get fuelType;
  @override
  int get page;
  @override
  int get size;

  /// Create a copy of StationFilterParams
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StationFilterParamsImplCopyWith<_$StationFilterParamsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
