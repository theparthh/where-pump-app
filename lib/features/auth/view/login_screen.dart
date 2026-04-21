import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/responsive_utils.dart';
import '../../common/theme/app_text_styles.dart';
import '../../common/theme/app_spacing.dart';
import '../../common/widgets/custom_button.dart';
import '../../common/widgets/custom_text_field.dart';
import '../controller/auth_controller.dart';
import '../state/login_state.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
        CurvedAnimation(parent: _animationController, curve: Curves.easeOut));
    _animationController.forward();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    if (_formKey.currentState!.validate()) {
      ref.read(loginControllerProvider.notifier).login(
            email: _emailController.text.trim(),
            password: _passwordController.text,
          );
    }
  }

  void _onStateChanged(LoginState? prev, LoginState next) {
    if (next.isSuccess) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        try {
          Fluttertoast.showToast(msg: 'Login successful!');
        } catch (_) {}
        Navigator.pushReplacementNamed(context, '/home');
      });
    } else if (next.isFailure) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        try {
          Fluttertoast.showToast(
            msg: next.errorMessage ?? 'Login failed',
            backgroundColor: Colors.red,
            textColor: Colors.white,
          );
        } catch (_) {}
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<LoginState>(loginControllerProvider, _onStateChanged);
    final loginState = ref.watch(loginControllerProvider);

    final size = MediaQuery.of(context).size;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final logoSize =
        context.responsive(mobile: 100.0, tablet: 120.0, desktop: 140.0);
    final iconSize =
        context.responsive(mobile: 50.0, tablet: 60.0, desktop: 70.0);

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [
                        AppColors.primaryDark,
                        AppColors.primary,
                        AppColors.primaryLight,
                      ]
                    : [
                        AppColors.secondary,
                        AppColors.secondaryLight,
                        AppColors.surface,
                      ],
              ),
            ),
          ),
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: context.responsive(mobile: 300.0, tablet: 400.0),
              height: context.responsive(mobile: 300.0, tablet: 400.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.1),
              ),
            ),
          ),
          Positioned(
            bottom: -150,
            left: -150,
            child: Container(
              width: context.responsive(mobile: 400.0, tablet: 500.0),
              height: context.responsive(mobile: 400.0, tablet: 500.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.05),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: context.responsive(
                      mobile: double.infinity,
                      tablet: 600.0,
                      desktop: 500.0),
                ),
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.responsiveScreenPadding(context),
                  ),
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: size.height * 0.08),
                            Center(
                              child: Column(
                                children: [
                                  Container(
                                    width: logoSize,
                                    height: logoSize,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          AppColors.primary,
                                          AppColors.primaryDark,
                                        ],
                                      ),
                                      borderRadius: BorderRadius.circular(
                                          context.responsiveFontSize(28)),
                                      boxShadow: [
                                        BoxShadow(
                                          color:
                                              AppColors.primary.withValues(alpha: 0.3),
                                          blurRadius: 20,
                                          offset: const Offset(0, 10),
                                        ),
                                      ],
                                    ),
                                    child: Icon(
                                      Icons.local_gas_station_rounded,
                                      size: iconSize,
                                      color: AppColors.secondary,
                                    ),
                                  ),
                                  SizedBox(
                                      height: AppSpacing.responsiveLg(context)),
                                  Text(
                                    AppStrings.welcomeBack,
                                    style: AppTextStyles.h1Responsive(context)
                                        .copyWith(fontWeight: FontWeight.w800),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(
                                      height: AppSpacing.responsiveSm(context)),
                                  Text(
                                    AppStrings.signInToContinue,
                                    style: AppTextStyles.bodyLargeResponsive(
                                            context)
                                        .copyWith(
                                            color: AppColors.textSecondary),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: AppSpacing.responsiveXxl(context)),
                            CustomTextField(
                              label: AppStrings.emailAddress,
                              hint: AppStrings.emailHint,
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              prefixIcon: Icon(Icons.email_outlined,
                                  color: AppColors.primary),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppStrings.pleaseEnterEmail;
                                }
                                if (!value.contains('@')) {
                                  return AppStrings.pleaseEnterValidEmail;
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: AppSpacing.responsiveLg(context)),
                            CustomTextField(
                              label: AppStrings.password,
                              hint: AppStrings.passwordHint,
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              prefixIcon: Icon(Icons.lock_outline_rounded,
                                  color: AppColors.primary),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: AppColors.textSecondary,
                                ),
                                onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return AppStrings.pleaseEnterPassword;
                                }
                                if (value.length < 6) {
                                  return AppStrings.passwordMinLength;
                                }
                                return null;
                              },
                            ),
                            SizedBox(height: AppSpacing.responsiveMd(context)),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () => Navigator.pushNamed(
                                    context, '/forgot-password'),
                                child: Text(
                                  AppStrings.forgotPassword,
                                  style: AppTextStyles.labelLargeResponsive(
                                          context)
                                      .copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: AppSpacing.responsiveXl(context)),
                            CustomButton(
                              text: AppStrings.signIn,
                              onPressed:
                                  loginState.isLoading ? null : _handleLogin,
                              isLoading: loginState.isLoading,
                            ),
                            SizedBox(height: AppSpacing.responsiveXl(context)),
                            Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    AppStrings.dontHaveAccount,
                                    style: AppTextStyles.bodyMediumResponsive(
                                            context)
                                        .copyWith(
                                            color: AppColors.textSecondary),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.pushNamed(
                                        context, '/register'),
                                    child: Text(
                                      AppStrings.signUp,
                                      style: AppTextStyles.labelLargeResponsive(
                                              context)
                                          .copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: AppSpacing.responsiveLg(context)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
