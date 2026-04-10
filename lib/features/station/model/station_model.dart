import 'station_api_model.dart';

enum FuelType { petrol, diesel, ev, powerPetrol, cng }

enum StationBrand { nayara, shell, hp, indian, reliance, other }

class StationModel {
  final String id;
  final String? ownerId;
  final String? ownerName;
  final String name;
  final StationBrand brand;
  final List<FuelType> fuelTypes;
  final String address;
  final String? fullLocation;
  final String city;
  final String area;
  final String phone;
  final String openTime;
  final String closeTime;
  final double latitude;
  final double longitude;
  final double rating;
  final bool isOpen;
  final double? distanceKm;

  StationModel({
    required this.id,
    this.ownerId,
    this.ownerName,
    required this.name,
    required this.brand,
    required this.fuelTypes,
    required this.address,
    this.fullLocation,
    required this.city,
    required this.area,
    required this.phone,
    required this.openTime,
    required this.closeTime,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.isOpen,
    this.distanceKm,
  });

  String get brandName {
    switch (brand) {
      case StationBrand.nayara:
        return 'Nayara Energy';
      case StationBrand.shell:
        return 'Shell';
      case StationBrand.hp:
        return 'HP';
      case StationBrand.indian:
        return 'Indian Oil';
      case StationBrand.reliance:
        return 'Reliance';
      case StationBrand.other:
        return name;
    }
  }

  String get timings => '${_formatTo12Hour(openTime)} - ${_formatTo12Hour(closeTime)}';

  /// Convert 24-hour time format to 12-hour format with AM/PM
  static String _formatTo12Hour(String time24) {
    try {
      // Handle formats like "08:00:00" or "08:00"
      final parts = time24.split(':');
      if (parts.isEmpty) return time24;

      int hour = int.tryParse(parts[0]) ?? 0;
      int minute = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;

      final period = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      final displayMinute = minute.toString().padLeft(2, '0');

      return '$displayHour:$displayMinute $period';
    } catch (e) {
      return time24;
    }
  }

  factory StationModel.fromApi(StationApiModel api) {
    return StationModel(
      id: api.id,
      ownerId: api.ownerId,
      ownerName: api.ownerName,
      name: api.name,
      brand: _parseBrand(api.brand),
      fuelTypes: api.fuelTypes.map(_parseFuelType).toList(),
      address: api.address,
      fullLocation: api.fullLocation,
      city: api.location,
      area: api.location,
      phone: api.contactNumber ?? '',
      openTime: api.openingTime,
      closeTime: api.closingTime,
      latitude: api.latitude,
      longitude: api.longitude,
      rating: 4.0,
      isOpen: api.status.toLowerCase() == 'open',
      distanceKm: api.distanceKm,
    );
  }

  static StationBrand _parseBrand(String brand) {
    switch (brand.toLowerCase()) {
      case 'hp':
        return StationBrand.hp;
      case 'shell':
        return StationBrand.shell;
      case 'nayara':
        return StationBrand.nayara;
      case 'indian oil':
      case 'indian':
        return StationBrand.indian;
      case 'reliance':
        return StationBrand.reliance;
      default:
        return StationBrand.other;
    }
  }

  static FuelType _parseFuelType(String type) {
    switch (type.toLowerCase()) {
      case 'petrol':
        return FuelType.petrol;
      case 'diesel':
        return FuelType.diesel;
      case 'cng':
        return FuelType.cng;
      case 'power':
      case 'power petrol':
        return FuelType.powerPetrol;
      case 'ev':
      case 'electric':
        return FuelType.ev;
      default:
        return FuelType.petrol;
    }
  }
}
