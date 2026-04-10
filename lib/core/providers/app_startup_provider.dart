import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'token_provider.dart';

part 'app_startup_provider.g.dart';

/// Enum representing the initial route for the app
enum AppStartupRoute {
  login,
  home,
}

/// Provider that checks token on cold start and determines initial route
/// - Valid token found → route to HomeScreen
/// - No token → route to LoginScreen
@riverpod
Future<AppStartupRoute> appStartup(Ref ref) async {
  // Check if user has a valid token
  final token = await ref.watch(tokenProvider.future);

  if (token != null && token.isNotEmpty) {
    // Valid token found, route to home
    return AppStartupRoute.home;
  } else {
    // No token, route to login
    return AppStartupRoute.login;
  }
}
