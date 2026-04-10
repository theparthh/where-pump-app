import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/theme/app_text_styles.dart';
import '../controller/auth_controller.dart';
import '../domain/usecases/logout_usecase.dart';
import '../state/profile_state.dart';
import '../widget/profile_header_widget.dart';
import '../widget/profile_menu_item.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(profileControllerProvider.notifier).loadProfile();
    });
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppStrings.logout, style: AppTextStyles.h4),
        content: Text('Are you sure you want to logout?',
            style: AppTextStyles.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(AppStrings.cancel,
                style: AppTextStyles.labelLarge
                    .copyWith(color: AppColors.textSecondary)),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              
              // Use LogoutUseCase to handle logout
              final logoutUseCase = ref.read(logoutUseCaseProvider);
              await logoutUseCase();
              
              if (mounted) {
                // Navigate to login and clear navigation stack
                Navigator.pushNamedAndRemoveUntil(context, '/login', (r) => false);
              }
            },
            child: Text(AppStrings.logout,
                style:
                    AppTextStyles.labelLarge.copyWith(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(profileControllerProvider);

    ref.listen<ProfileState>(profileControllerProvider, (_, next) {
      if (next.isFailure && next.errorMessage != null) {
        Fluttertoast.showToast(
          msg: next.errorMessage!,
          backgroundColor: Colors.red,
          textColor: Colors.white,
        );
      }
    });

    final user = profileState.user;

    return Scaffold(
      body: SafeArea(
        child: profileState.isLoading && user == null
            ? const Center(child: CircularProgressIndicator())
            : RefreshIndicator(
                onRefresh: () =>
                    ref.read(profileControllerProvider.notifier).loadProfile(),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      ProfileHeaderWidget(
                        name: user?.name ?? 'User',
                        email: user?.email ?? '',
                        phone: user?.phone ?? '',
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Padding(
                        padding:
                            const EdgeInsets.all(AppSpacing.screenPadding),
                        child: Column(
                          children: [
                            ProfileMenuItem(
                              icon: Icons.person_outline,
                              title: AppStrings.editProfile,
                              onTap: () async {
                                await Navigator.of(context, rootNavigator: true)
                                    .pushNamed('/edit-profile');
                                // Reload profile after edit
                                ref
                                    .read(profileControllerProvider.notifier)
                                    .loadProfile();
                              },
                            ),
                            ProfileMenuItem(
                              icon: Icons.notifications_outlined,
                              title: AppStrings.notifications,
                              onTap: () {},
                            ),
                            ProfileMenuItem(
                              icon: Icons.help_outline,
                              title: AppStrings.helpSupport,
                              onTap: () {},
                            ),
                            ProfileMenuItem(
                              icon: Icons.info_outline,
                              title: AppStrings.aboutUs,
                              onTap: () {},
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            ProfileMenuItem(
                              icon: Icons.logout,
                              title: AppStrings.logout,
                              iconColor: AppColors.error,
                              textColor: AppColors.error,
                              onTap: _showLogoutDialog,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
