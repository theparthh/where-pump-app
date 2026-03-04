import '../model/onboarding_model.dart';

/// State for onboarding screen
class OnboardingState {
  final int currentPage;
  final List<OnboardingPageModel> pages;
  final bool isLastPage;
  final bool isLoading;

  const OnboardingState({
    this.currentPage = 0,
    this.pages = const [],
    this.isLastPage = false,
    this.isLoading = false,
  });

  OnboardingState copyWith({
    int? currentPage,
    List<OnboardingPageModel>? pages,
    bool? isLastPage,
    bool? isLoading,
  }) {
    return OnboardingState(
      currentPage: currentPage ?? this.currentPage,
      pages: pages ?? this.pages,
      isLastPage: isLastPage ?? this.isLastPage,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is OnboardingState &&
        other.currentPage == currentPage &&
        other.pages == pages &&
        other.isLastPage == isLastPage &&
        other.isLoading == isLoading;
  }

  @override
  int get hashCode {
    return currentPage.hashCode ^
        pages.hashCode ^
        isLastPage.hashCode ^
        isLoading.hashCode;
  }
}

