import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_strings.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/widgets/custom_button.dart';
import '../controller/onboarding_controller.dart';
import '../widget/onboarding_page_widget.dart';
import '../widget/page_indicator_widget.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer(
          builder: (context, ref, child) {
            final state = ref.watch(onboardingControllerProvider);
            final controller = ref.read(onboardingControllerProvider.notifier);
            final pageController = ref.watch(pageControllerProvider);

            return Column(
              children: [
                // Page View
                Expanded(
                  child: PageView.builder(
                    controller: pageController,
                    onPageChanged: controller.onPageChanged,
                    itemCount: state.pages.length,
                    itemBuilder: (context, index) {
                      final page = state.pages[index];
                      return OnboardingPageWidget(
                        icon: page.icon,
                        title: page.title,
                        description: page.description,
                      );
                    },
                  ),
                ),

                // Page Indicator
                PageIndicatorWidget(
                  currentPage: state.currentPage,
                  pageCount: state.pages.length,
                ),

                // Action Buttons
                Padding(
                  padding: EdgeInsets.all(AppSpacing.responsiveScreenPadding(context)),
                  child: Column(
                    children: [
                      // Primary Button (Next/Get Started)
                      CustomButton(
                        text: state.isLastPage
                            ? AppStrings.getStarted
                            : AppStrings.next,
                        onPressed: state.isLoading
                            ? null
                            : () {
                                if (state.isLastPage) {
                                  controller.completeOnboarding(context);
                                } else {
                                  controller.nextPage();
                                }
                              },
                        isLoading: state.isLoading,
                      ),

                      SizedBox(height: AppSpacing.responsiveMd(context)),

                      // Skip Button
                      if (!state.isLastPage)
                        CustomButton(
                          text: AppStrings.skip,
                          variant: ButtonVariant.text,
                          onPressed: state.isLoading
                              ? null
                              : () => controller.completeOnboarding(context),
                        ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
