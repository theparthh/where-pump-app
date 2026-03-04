import '../model/station_model.dart';

class StationRepository {
  static List<StationModel> getDummyStations() {
    return [
      // Your specified example
      StationModel(
        id: '0',
        name: 'Nayara Odhav Fuel Station',
        brand: StationBrand.nayara,
        fuelTypes: [
          FuelType.petrol,
          FuelType.diesel,
          FuelType.powerPetrol,
          FuelType.ev,
        ],
        address: 'Odhav Industrial Estate, Ahmedabad',
        city: 'Ahmedabad',
        area: 'Odhav',
        phone: '+91 79 2286 0000',
        openTime: '6:00 AM',
        closeTime: '10:00 PM',
        latitude: 22.9941,
        longitude: 72.6556,
        rating: 4.5,
        isOpen: true,
      ),
      StationModel(
        id: '1',
        name: 'Nayara Energy Satellite',
        brand: StationBrand.nayara,
        fuelTypes: [FuelType.petrol, FuelType.diesel, FuelType.powerPetrol],
        address: 'Satellite Road, Near Jodhpur Cross Roads',
        city: 'Ahmedabad',
        area: 'Satellite',
        phone: '+91 79 2630 1234',
        openTime: '06:00 AM',
        closeTime: '11:00 PM',
        latitude: 23.0225,
        longitude: 72.5714,
        rating: 4.5,
        isOpen: true,
      ),
      StationModel(
        id: '2',
        name: 'Shell CNG Maninagar',
        brand: StationBrand.shell,
        fuelTypes: [FuelType.petrol, FuelType.diesel, FuelType.powerPetrol],
        address: 'Maninagar Railway Station Road',
        city: 'Ahmedabad',
        area: 'Maninagar',
        phone: '+91 79 2546 7890',
        openTime: '24 Hours',
        closeTime: '24 Hours',
        latitude: 22.9941,
        longitude: 72.6056,
        rating: 4.2,
        isOpen: true,
      ),
      StationModel(
        id: '3',
        name: 'EV Charging Hub SG Highway',
        brand: StationBrand.reliance,
        fuelTypes: [FuelType.ev],
        address: 'SG Highway, Near Rajpath Club',
        city: 'Ahmedabad',
        area: 'SG Highway',
        phone: '+91 79 4000 5678',
        openTime: '24 Hours',
        closeTime: '24 Hours',
        latitude: 23.0395,
        longitude: 72.5267,
        rating: 4.8,
        isOpen: true,
      ),
      StationModel(
        id: '4',
        name: 'HP Petrol Pump Vastrapur',
        brand: StationBrand.hp,
        fuelTypes: [FuelType.petrol, FuelType.diesel, FuelType.powerPetrol],
        address: 'Vastrapur Lake Road',
        city: 'Ahmedabad',
        area: 'Vastrapur',
        phone: '+91 79 2630 9876',
        openTime: '06:00 AM',
        closeTime: '10:00 PM',
        latitude: 23.0395,
        longitude: 72.5267,
        rating: 4.3,
        isOpen: true,
      ),
      StationModel(
        id: '5',
        name: 'Indian Oil CNG Paldi',
        brand: StationBrand.indian,
        fuelTypes: [FuelType.petrol, FuelType.diesel],
        address: 'Paldi Char Rasta',
        city: 'Ahmedabad',
        area: 'Paldi',
        phone: '+91 79 2658 1234',
        openTime: '06:00 AM',
        closeTime: '11:00 PM',
        latitude: 23.0176,
        longitude: 72.5647,
        rating: 4.1,
        isOpen: false,
      ),
      StationModel(
        id: '6',
        name: 'Nayara Energy Bopal',
        brand: StationBrand.nayara,
        fuelTypes: [FuelType.petrol, FuelType.diesel, FuelType.powerPetrol],
        address: 'Bopal - Ghuma Road',
        city: 'Ahmedabad',
        area: 'Bopal',
        phone: '+91 79 2970 5432',
        openTime: '06:00 AM',
        closeTime: '11:00 PM',
        latitude: 23.0395,
        longitude: 72.4567,
        rating: 4.6,
        isOpen: true,
      ),
    ];
  }

  static List<StationModel> searchStations(String query) {
    final stations = getDummyStations();
    if (query.isEmpty) return stations;

    return stations.where((station) {
      return station.name.toLowerCase().contains(query.toLowerCase()) ||
          station.area.toLowerCase().contains(query.toLowerCase()) ||
          station.city.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  static List<StationModel> filterByFuelType(FuelType? fuelType) {
    final stations = getDummyStations();
    if (fuelType == null) return stations;

    return stations.where((station) {
      return station.fuelTypes.contains(fuelType);
    }).toList();
  }

  static List<StationModel> filterByBrand(StationBrand? brand) {
    final stations = getDummyStations();
    if (brand == null) return stations;

    return stations.where((station) {
      return station.brand == brand;
    }).toList();
  }

  static List<StationModel> filterByFuelTypeAndBrand(
    FuelType? fuelType,
    StationBrand? brand,
  ) {
    final stations = getDummyStations();
    
    return stations.where((station) {
      final matchesFuelType = fuelType == null || station.fuelTypes.contains(fuelType);
      final matchesBrand = brand == null || station.brand == brand;
      return matchesFuelType && matchesBrand;
    }).toList();
  }
}
