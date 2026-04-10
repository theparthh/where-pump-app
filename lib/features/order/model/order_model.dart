import '../../station/model/station_model.dart';
import 'order_api_model.dart';

enum OrderStatus { pending, accepted, delivered, cancelled }

class OrderModel {
  final String id;
  final String stationId;
  final String stationName;
  final String? slotId;
  final String? slotTime;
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
    this.slotId,
    this.slotTime,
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
      case FuelType.cng:
        return 'CNG';
    }
  }

  String get statusText {
    switch (status) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.accepted:
        return 'Accepted';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }

  factory OrderModel.fromApi(OrderApiModel api,
      {String stationName = ''}) {
    return OrderModel(
      id: api.id,
      stationId: api.stationId,
      stationName: api.stationName ?? (stationName.isNotEmpty ? stationName : 'Station'),
      slotId: api.slotId,
      slotTime: api.slotTime,
      fuelType: _parseFuelType(api.fuelType),
      quantity: api.quantity,
      pricePerLiter: api.quantity > 0 ? api.amount / api.quantity : 0,
      totalAmount: api.amount,
      status: _parseStatus(api.orderStatus),
      orderDate: api.orderDate != null
          ? DateTime.tryParse(api.orderDate!) ?? DateTime.now()
          : DateTime.now(),
      completedDate: api.invoiceDate != null
          ? DateTime.tryParse(api.invoiceDate!)
          : null,
    );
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
        return FuelType.powerPetrol;
      default:
        return FuelType.petrol;
    }
  }

  static OrderStatus _parseStatus(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return OrderStatus.pending;
      case 'accepted':
        return OrderStatus.accepted;
      case 'delivered':
        return OrderStatus.delivered;
      case 'cancelled':
        return OrderStatus.cancelled;
      default:
        return OrderStatus.pending;
    }
  }
}
