import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../model/onboarding_model.dart';

/// Repository for onboarding data
class OnboardingRepository {
  /// Get all onboarding pages
  static List<OnboardingPageModel> getOnboardingPages() {
    return [
      const OnboardingPageModel(
        icon: Icons.search,
        title: AppStrings.onboardingTitle1,
        description: AppStrings.onboardingDesc1,
      ),
      const OnboardingPageModel(
        icon: Icons.local_gas_station,
        title: AppStrings.onboardingTitle2,
        description: AppStrings.onboardingDesc2,
      ),
      const OnboardingPageModel(
        icon: Icons.history,
        title: AppStrings.onboardingTitle3,
        description: AppStrings.onboardingDesc3,
      ),
    ];
  }

  /// Get total number of pages
  static int getPageCount() {
    return getOnboardingPages().length;
  }

  /// Check if page is last
  static bool isLastPage(int currentPage) {
    return currentPage == getPageCount() - 1;
  }
}
