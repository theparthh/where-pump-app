enum FuelType { petrol, diesel, ev, powerPetrol }

enum StationBrand { nayara, shell, hp, indian, reliance }

class StationModel {
  final String id;
  final String name;
  final StationBrand brand;
  final List<FuelType> fuelTypes;
  final String address;
  final String city;
  final String area;
  final String phone;
  final String openTime;
  final String closeTime;
  final double latitude;
  final double longitude;
  final double rating;
  final bool isOpen;

  StationModel({
    required this.id,
    required this.name,
    required this.brand,
    required this.fuelTypes,
    required this.address,
    required this.city,
    required this.area,
    required this.phone,
    required this.openTime,
    required this.closeTime,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.isOpen,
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
    }
  }

  String get timings => '$openTime - $closeTime';
}
