import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/constants/pref_keys.dart';
import '../../../core/constants/secure_storage_keys.dart';
import '../../../core/services/storage_service.dart';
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
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  @override
  void initState() {
    super.initState();
    _checkAuthAndNavigate();
  }

  Future<void> _checkAuthAndNavigate() async {
    await Future.delayed(const Duration(milliseconds: 1500));

    if (!mounted) return;

    // Check for valid token in secure storage
    final token = await _storage.read(key: SecureStorageKeys.authToken);
    final isLogin = StorageService.getBool(PrefKeys.isLogin);

    if (!mounted) return;

    // Navigate based on token validity
    if (token != null && token.isNotEmpty && isLogin) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      // Clear any stale data if token is missing
      if (isLogin) {
        await _clearAuthData();
      }
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/onboarding');
    }
  }

  Future<void> _clearAuthData() async {
    await _storage.delete(key: SecureStorageKeys.authToken);
    await StorageService.setBool(PrefKeys.isLogin, false);
    await StorageService.remove(PrefKeys.authToken);
    await StorageService.remove(PrefKeys.userId);
    await StorageService.remove(PrefKeys.userName);
    await StorageService.remove(PrefKeys.userEmail);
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
                color: AppColors.surface.withValues(alpha: 0.8),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
