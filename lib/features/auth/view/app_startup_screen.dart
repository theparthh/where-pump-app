import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/app_startup_provider.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_text_styles.dart';
import '../../common/theme/app_spacing.dart';

/// Screen that checks token on cold start and routes accordingly
/// - Valid token found → route to HomeScreen
/// - No token → route to LoginScreen
class AppStartupScreen extends ConsumerWidget {
  const AppStartupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final startupState = ref.watch(appStartupProvider);

    return startupState.when(
      data: (route) {
        // Navigate based on startup route
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!context.mounted) return;
          
          switch (route) {
            case AppStartupRoute.home:
              Navigator.pushReplacementNamed(context, '/home');
              break;
            case AppStartupRoute.login:
              Navigator.pushReplacementNamed(context, '/onboarding');
              break;
          }
        });

        // Show loading while navigating
        return _buildLoadingScreen(context);
      },
      loading: () => _buildLoadingScreen(context),
      error: (error, stack) {
        // On error, navigate to login
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!context.mounted) return;
          Navigator.pushReplacementNamed(context, '/onboarding');
        });
        return _buildLoadingScreen(context);
      },
    );
  }

  Widget _buildLoadingScreen(BuildContext context) {
    final iconSize = context.responsive(mobile: 80.0, tablet: 100.0, desktop: 120.0);
    
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.local_gas_station_rounded,
              size: iconSize,
              color: AppColors.surface,
            ),
            SizedBox(height: AppSpacing.responsiveLg(context)),
            Text(
              'WherePump',
              style: AppTextStyles.h1Responsive(context).copyWith(color: AppColors.surface),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSpacing.responsiveSm(context)),
            Text(
              'Find fuel stations near you',
              style: AppTextStyles.bodyMediumResponsive(context).copyWith(
                color: AppColors.surface.withValues(alpha: 0.8),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: AppSpacing.responsiveXl(context)),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.surface),
            ),
          ],
        ),
      ),
    );
  }
}
