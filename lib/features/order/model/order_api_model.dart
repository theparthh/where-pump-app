class OrderApiModel {
  final String id;
  final String? userId;
  final String stationId;
  final String? stationName;
  final String slotId;
  final String? slotTime;
  final String fuelType;
  final double quantity;
  final double amount;
  final String orderStatus;
  final String? orderDate;
  final String? invoiceDate;

  OrderApiModel({
    required this.id,
    this.userId,
    required this.stationId,
    this.stationName,
    required this.slotId,
    this.slotTime,
    required this.fuelType,
    required this.quantity,
    required this.amount,
    required this.orderStatus,
    this.orderDate,
    this.invoiceDate,
  });

  factory OrderApiModel.fromJson(Map<String, dynamic> json) => OrderApiModel(
        id: json['id']?.toString() ?? '',
        userId: json['userId']?.toString(),
        stationId: json['stationId']?.toString() ?? '',
        stationName: json['stationName']?.toString(),
        slotId: json['slotId']?.toString() ?? '',
        slotTime: json['slotTime']?.toString(),
        fuelType: json['fuelType']?.toString() ?? '',
        quantity: (json['quantity'] as num?)?.toDouble() ?? 0.0,
        amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
        orderStatus: json['orderStatus']?.toString() ?? 'Pending',
        orderDate: json['orderDate']?.toString(),
        invoiceDate: json['invoiceDate']?.toString(),
      );
}

class PlaceOrderRequest {
  final String stationId;
  final String slotId;
  final String fuelType;
  final double quantity;
  final double amount;

  PlaceOrderRequest({
    required this.stationId,
    required this.slotId,
    required this.fuelType,
    required this.quantity,
    required this.amount,
  });

  Map<String, dynamic> toJson() => {
        'stationId': stationId,
        'slotId': slotId,
        'fuelType': fuelType,
        'quantity': quantity,
        'amount': amount,
      };
}
