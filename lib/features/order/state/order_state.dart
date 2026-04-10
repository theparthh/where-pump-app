import '../model/order_model.dart';

enum OrderListStatus { initial, loading, success, failure }

enum PlaceOrderStatus { initial, loading, success, failure }

class OrderListState {
  final OrderListStatus status;
  final List<OrderModel> orders;
  final String? errorMessage;
  final int page;
  final bool hasMore;

  const OrderListState({
    this.status = OrderListStatus.initial,
    this.orders = const [],
    this.errorMessage,
    this.page = 0,
    this.hasMore = true,
  });

  bool get isLoading => status == OrderListStatus.loading;
  bool get isSuccess => status == OrderListStatus.success;
  bool get isFailure => status == OrderListStatus.failure;

  OrderListState copyWith({
    OrderListStatus? status,
    List<OrderModel>? orders,
    String? errorMessage,
    int? page,
    bool? hasMore,
  }) {
    return OrderListState(
      status: status ?? this.status,
      orders: orders ?? this.orders,
      errorMessage: errorMessage ?? this.errorMessage,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

class PlaceOrderState {
  final PlaceOrderStatus status;
  final OrderModel? order;
  final String? errorMessage;

  const PlaceOrderState({
    this.status = PlaceOrderStatus.initial,
    this.order,
    this.errorMessage,
  });

  bool get isLoading => status == PlaceOrderStatus.loading;
  bool get isSuccess => status == PlaceOrderStatus.success;
  bool get isFailure => status == PlaceOrderStatus.failure;

  PlaceOrderState copyWith({
    PlaceOrderStatus? status,
    OrderModel? order,
    String? errorMessage,
  }) {
    return PlaceOrderState(
      status: status ?? this.status,
      order: order ?? this.order,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
