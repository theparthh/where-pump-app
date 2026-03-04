import '../model/order_model.dart';
import '../../station/model/station_model.dart';

class OrderRepository {
  static List<OrderModel> getDummyOrders() {
    return [
      OrderModel(
        id: 'ORD001',
        stationId: '1',
        stationName: 'Nayara Energy Satellite',
        fuelType: FuelType.petrol,
        quantity: 20.0,
        pricePerLiter: 96.50,
        totalAmount: 1930.0,
        status: OrderStatus.completed,
        orderDate: DateTime.now().subtract(const Duration(days: 5)),
        completedDate: DateTime.now().subtract(const Duration(days: 5)),
      ),
      OrderModel(
        id: 'ORD002',
        stationId: '2',
        stationName: 'Shell CNG Maninagar',
        fuelType: FuelType.diesel,
        quantity: 30.0,
        pricePerLiter: 89.20,
        totalAmount: 2676.0,
        status: OrderStatus.confirmed,
        orderDate: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      OrderModel(
        id: 'ORD003',
        stationId: '3',
        stationName: 'EV Charging Hub SG Highway',
        fuelType: FuelType.ev,
        quantity: 50.0,
        pricePerLiter: 12.0,
        totalAmount: 600.0,
        status: OrderStatus.completed,
        orderDate: DateTime.now().subtract(const Duration(days: 10)),
        completedDate: DateTime.now().subtract(const Duration(days: 10)),
      ),
    ];
  }

  static OrderModel? getOrderById(String id) {
    try {
      return getDummyOrders().firstWhere((order) => order.id == id);
    } catch (e) {
      return null;
    }
  }
}
