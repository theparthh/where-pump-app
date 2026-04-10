import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/services/storage_service.dart';
import 'features/common/theme/app_theme.dart';
import 'features/common/theme/theme_manager.dart';
import 'features/auth/view/splash_screen.dart';
import 'features/auth/view/onboarding_screen.dart';
import 'features/auth/view/login_screen.dart';
import 'features/auth/view/register_screen.dart';
import 'features/auth/view/forgot_password_screen.dart';
import 'features/auth/view/edit_profile_screen.dart';
import 'features/common/widgets/main_navigation.dart';
import 'features/station/view/station_details_screen.dart';
import 'features/station/model/station_model.dart';
import 'features/slot/view/slot_selection_screen.dart';
import 'features/slot/view/order_summary_screen.dart';
import 'features/slot/model/slot_model.dart';
import 'features/order/view/place_order_screen.dart';
import 'features/order/view/order_success_screen.dart';
import 'features/order/view/order_details_screen.dart';
import 'features/order/model/order_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();

  runApp(
    const ProviderScope(
      child: WherePumpApp(),
    ),
  );
}

class WherePumpApp extends ConsumerWidget {
  const WherePumpApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeManager = ref.watch(themeManagerProvider);

    return MaterialApp(
      title: 'WherePump',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeManager.themeMode,
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const SplashScreen());
          case '/onboarding':
            return MaterialPageRoute(builder: (_) => const OnboardingScreen());
          case '/login':
            return MaterialPageRoute(builder: (_) => const LoginScreen());
          case '/register':
            return MaterialPageRoute(builder: (_) => const RegisterScreen());
          case '/forgot-password':
            return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
          case '/home':
            return MaterialPageRoute(builder: (_) => const MainNavigation());
          case '/station-details':
            final station = settings.arguments as StationModel;
            return MaterialPageRoute(builder: (_) => StationDetailsScreen(station: station));
          case '/slot-selection':
            final station = settings.arguments as StationModel;
            return MaterialPageRoute(builder: (_) => SlotSelectionScreen(station: station));
          case '/order-summary':
            final args = settings.arguments as Map<String, dynamic>;
            return MaterialPageRoute(
              builder: (_) => OrderSummaryScreen(
                station: args['station'] as StationModel,
                slot: args['slot'] as SlotModel,
                date: args['date'] as String?,
              ),
            );
          case '/place-order':
            final station = settings.arguments as StationModel;
            return MaterialPageRoute(builder: (_) => PlaceOrderScreen(station: station));
          case '/order-success':
            final order = settings.arguments as OrderModel?;
            return MaterialPageRoute(builder: (_) => OrderSuccessScreen(order: order));
          case '/order-details':
            final order = settings.arguments as OrderModel;
            return MaterialPageRoute(builder: (_) => OrderDetailsScreen(order: order));
          case '/edit-profile':
            return MaterialPageRoute(builder: (_) => const EditProfileScreen());
          default:
            return MaterialPageRoute(builder: (_) => const SplashScreen());
        }
      },
    );
  }
}
