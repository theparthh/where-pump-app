import '../../station/model/station_model.dart';

enum OrderStatus { pending, confirmed, preparing, ready, completed, cancelled }

class OrderModel {
  final String id;
  final String stationId;
  final String stationName;
  final FuelType fuelType;
  final double quantity;
  final double pricePerLiter;
  final double totalAmount;
  final OrderStatus status;
  final DateTime orderDate;
  final DateTime? completedDate;

  OrderModel({
    required this.id,
    required this.stationId,
    required this.stationName,
    required this.fuelType,
    required this.quantity,
    required this.pricePerLiter,
    required this.totalAmount,
    required this.status,
    required this.orderDate,
    this.completedDate,
  });

  String get fuelTypeName {
    switch (fuelType) {
      case FuelType.petrol:
        return 'Petrol';
      case FuelType.diesel:
        return 'Diesel';
      case FuelType.ev:
        return 'EV Charging';
      case FuelType.powerPetrol:
        return 'Power Petrol';
    }
  }

  String get statusText {
    switch (status) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.confirmed:
        return 'Confirmed';
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.ready:
        return 'Ready';
      case OrderStatus.completed:
        return 'Completed';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }
}
