class ApiConstants {
  ApiConstants._();

  // Change this to your server IP/host. Use 10.0.2.2 for Android emulator localhost.
  static const String baseUrl = 'http://172.20.10.4:8089/';
// 172.20.10.4
  // Auth
  static const String login = 'api/auth/login';
  static const String register = 'api/auth/register';
  static const String me = 'api/auth/me';

  // Stations
  static const String stations = 'api/user/stations';
  static String stationSlots(String stationId) =>
      'api/user/stations/$stationId/slots';

  // Orders
  static const String orders = 'api/user/orders';
  static String cancelOrder(String orderId) =>
      'api/user/orders/$orderId/cancel';

  // Profile
  static const String profile = 'api/user/profile';
}
