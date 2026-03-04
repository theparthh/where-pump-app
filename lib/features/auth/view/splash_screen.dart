import 'package:flutter/material.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../common/theme/app_colors.dart';
import '../../common/theme/app_text_styles.dart';
import '../../common/theme/app_spacing.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToOnboarding();
  }

  Future<void> _navigateToOnboarding() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/onboarding');
    }
  }

  @override
  Widget build(BuildContext context) {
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
                color: AppColors.surface.withOpacity(0.8),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
