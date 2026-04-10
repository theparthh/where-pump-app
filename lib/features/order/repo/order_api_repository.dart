import 'package:dartz/dartz.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/app_exception.dart';
import '../../../core/constants/api_constants.dart';
import '../model/order_api_model.dart';

abstract class IOrderRepo {
  Future<Either<AppException, Map<String, dynamic>>> getOrders({int page = 0, int size = 10});
  Future<Either<AppException, OrderApiModel>> getOrderById(String orderId);
  Future<Either<AppException, OrderApiModel>> placeOrder(PlaceOrderRequest request);
  Future<Either<AppException, Map<String, dynamic>>> cancelOrder(String orderId);
}

class OrderApiRepository implements IOrderRepo {
  @override
  Future<Either<AppException, Map<String, dynamic>>> getOrders(
      {int page = 0, int size = 10}) async {
    final result = await ApiClient.get(
      ApiConstants.orders,
      query: {'page': page, 'size': size},
    );
    return result.fold(
      Left.new,
      (body) => Right(body['data'] as Map<String, dynamic>? ?? {}),
    );
  }

  @override
  Future<Either<AppException, OrderApiModel>> getOrderById(String orderId) async {
    final result = await ApiClient.get('${ApiConstants.orders}/$orderId');
    return result.fold(
      Left.new,
      (body) => Right(OrderApiModel.fromJson(body['data'] as Map<String, dynamic>? ?? {})),
    );
  }

  @override
  Future<Either<AppException, OrderApiModel>> placeOrder(PlaceOrderRequest request) async {
    final result = await ApiClient.post(ApiConstants.orders, request.toJson());
    return result.fold(
      Left.new,
      (body) => Right(OrderApiModel.fromJson(body['data'] as Map<String, dynamic>? ?? {})),
    );
  }

  @override
  Future<Either<AppException, Map<String, dynamic>>> cancelOrder(String orderId) async {
    final result = await ApiClient.patch(ApiConstants.cancelOrder(orderId));
    return result.fold(
      Left.new,
      (body) => Right(body['data'] as Map<String, dynamic>? ?? {}),
    );
  }
}
