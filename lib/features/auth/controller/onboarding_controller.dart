import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/onboarding_state.dart';
import '../repository/onboarding_repository.dart';

/// Controller for onboarding screen
class OnboardingController extends StateNotifier<OnboardingState> {
  final PageController pageController;

  OnboardingController({PageController? pageController})
      : pageController = pageController ?? PageController(),
        super(OnboardingState(
          pages: OnboardingRepository.getOnboardingPages(),
        ));

  /// Initialize the controller
  void initialize() {
    state = state.copyWith(
      pages: OnboardingRepository.getOnboardingPages(),
      currentPage: 0,
      isLastPage: false,
    );
  }

  /// Handle page change
  void onPageChanged(int page) {
    state = state.copyWith(
      currentPage: page,
      isLastPage: OnboardingRepository.isLastPage(page),
    );
  }

  /// Go to next page
  Future<void> nextPage() async {
    if (state.isLastPage) {
      return;
    }

    await pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  /// Go to previous page
  Future<void> previousPage() async {
    if (state.currentPage == 0) {
      return;
    }

    await pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  /// Skip to last page
  Future<void> skipToEnd() async {
    final lastPage = state.pages.length - 1;
    await pageController.animateToPage(
      lastPage,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  /// Complete onboarding
  Future<void> completeOnboarding(BuildContext context) async {
    state = state.copyWith(isLoading: true);

    // Simulate saving onboarding completion status
    await Future.delayed(const Duration(milliseconds: 500));

    state = state.copyWith(isLoading: false);

    if (context.mounted) {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}

/// Provider for onboarding controller
final onboardingControllerProvider =
    StateNotifierProvider.autoDispose<OnboardingController, OnboardingState>(
  (ref) {
    final controller = OnboardingController();
    controller.initialize();
    return controller;
  },
);

/// Provider for page controller
final pageControllerProvider = Provider.autoDispose<PageController>((ref) {
  final controller = ref.watch(onboardingControllerProvider.notifier);
  return controller.pageController;
});
