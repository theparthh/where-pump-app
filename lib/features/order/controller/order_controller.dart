import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/order_api_model.dart';
import '../model/order_model.dart';
import '../repo/order_api_repository.dart';
import '../state/order_state.dart';

final orderRepoProvider = Provider<IOrderRepo>((_) => OrderApiRepository());

// ─── Order List ──────────────────────────────────────────────────────────────

final orderListControllerProvider =
    StateNotifierProvider.autoDispose<OrderListController, OrderListState>(
  (ref) => OrderListController(ref.read(orderRepoProvider)),
);

class OrderListController extends StateNotifier<OrderListState> {
  final IOrderRepo _repo;

  OrderListController(this._repo) : super(const OrderListState());

  Future<void> loadOrders({bool refresh = false}) async {
    if (state.isLoading) return;
    final nextPage = refresh ? 0 : state.page;
    state = state.copyWith(
      status: OrderListStatus.loading,
      orders: refresh ? [] : state.orders,
      page: nextPage,
    );

    final result = await _repo.getOrders(page: nextPage);
    result.fold(
      (e) => state = state.copyWith(
        status: OrderListStatus.failure,
        errorMessage: e.message.isNotEmpty ? e.message : 'Failed to load orders',
      ),
      (data) {
        final content = data['content'] as List<dynamic>? ?? [];
        final orders = content
            .whereType<Map<String, dynamic>>()
            .map((j) => OrderModel.fromApi(OrderApiModel.fromJson(j)))
            .toList();
        final isLast = data['last'] as bool? ?? true;
        state = state.copyWith(
          status: OrderListStatus.success,
          orders: refresh ? orders : [...state.orders, ...orders],
          page: nextPage + 1,
          hasMore: !isLast,
        );
      },
    );
  }

  Future<void> cancelOrder(String orderId) async {
    final result = await _repo.cancelOrder(orderId);
    result.fold(
      (e) => state = state.copyWith(
        status: OrderListStatus.failure,
        errorMessage: e.message.isNotEmpty ? e.message : 'Failed to cancel order',
      ),
      (_) {
        // Update local list status
        final updated = state.orders.map((o) {
          if (o.id == orderId) {
            return OrderModel(
              id: o.id,
              stationId: o.stationId,
              stationName: o.stationName,
              slotId: o.slotId,
              slotTime: o.slotTime,
              fuelType: o.fuelType,
              quantity: o.quantity,
              pricePerLiter: o.pricePerLiter,
              totalAmount: o.totalAmount,
              status: OrderStatus.cancelled,
              orderDate: o.orderDate,
              completedDate: o.completedDate,
            );
          }
          return o;
        }).toList();
        state = state.copyWith(
            status: OrderListStatus.success, orders: updated);
      },
    );
  }
}

// ─── Place Order ─────────────────────────────────────────────────────────────

final placeOrderControllerProvider =
    StateNotifierProvider.autoDispose<PlaceOrderController, PlaceOrderState>(
  (ref) => PlaceOrderController(ref.read(orderRepoProvider)),
);

class PlaceOrderController extends StateNotifier<PlaceOrderState> {
  final IOrderRepo _repo;

  PlaceOrderController(this._repo) : super(const PlaceOrderState());

  Future<void> placeOrder({
    required String stationId,
    required String slotId,
    required String fuelType,
    required double quantity,
    required double amount,
    String? stationName,
  }) async {
    state = state.copyWith(status: PlaceOrderStatus.loading);

    final result = await _repo.placeOrder(PlaceOrderRequest(
      stationId: stationId,
      slotId: slotId,
      fuelType: fuelType,
      quantity: quantity,
      amount: amount,
    ));

    result.fold(
      (e) => state = state.copyWith(
        status: PlaceOrderStatus.failure,
        errorMessage: e.message.isNotEmpty ? e.message : 'Failed to place order',
      ),
      (apiOrder) => state = state.copyWith(
        status: PlaceOrderStatus.success,
        order: OrderModel.fromApi(apiOrder, stationName: stationName ?? ''),
      ),
    );
  }

  void reset() => state = const PlaceOrderState();
}
