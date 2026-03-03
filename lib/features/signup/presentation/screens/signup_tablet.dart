import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:cleanarchitecturetemplate/features/signup/providers/signup_provider.dart';
import 'package:cleanarchitecturetemplate/core/enums/app_enums.dart';
import 'package:cleanarchitecturetemplate/core/constants/app_constants.dart';
import 'package:cleanarchitecturetemplate/core/theme/app_colors.dart';
import 'package:cleanarchitecturetemplate/core/extensions/context_extensions.dart';
import 'package:cleanarchitecturetemplate/core/extensions/responsive_extension.dart';
import 'package:cleanarchitecturetemplate/core/widgets/inputs/custom_text_field.dart';
import 'package:cleanarchitecturetemplate/core/widgets/animated/animated_button.dart';
import 'package:cleanarchitecturetemplate/core/widgets/animated/fade_in_widget.dart';
import 'package:cleanarchitecturetemplate/core/widgets/buttons/custom_text_button.dart';
import 'package:cleanarchitecturetemplate/core/widgets/snackbars/custom_snackbars.dart';
import 'package:cleanarchitecturetemplate/core/widgets/more/app_logo_widget.dart';

class SignupTablet extends StatefulWidget {
  const SignupTablet({super.key});

  @override
  State<SignupTablet> createState() => _SignupTabletState();
}

class _SignupTabletState extends State<SignupTablet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _countryController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  Future<void> _onSignup() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final provider = context.read<SignupProvider>();
    final success = await provider.signup(
      name: _nameController.text.trim(),
      password: _passwordController.text,
      country: _countryController.text.trim(),
    );
    if (!mounted) return;
    if (success) {
      CustomSnackbar.show(
        context: context,
        message: 'Account created successfully! 🎉',
        type: SnackbarType.success,
      );
    } else {
      CustomSnackbar.show(
        context: context,
        message: provider.errorMessage ?? 'Something went wrong. Try again.',
        type: SnackbarType.error,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final sh = MediaQuery.of(context).size.height;
    // Logo clamped to screen height — safe on any resolution
    final logoSize = (sh * 0.14).clamp(80.0, 120.0);

    return Scaffold(
      body: Row(
        children: [
          // ── Left: Gradient Branding Panel ──────────────────────────────
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF6C63FF), AppColors.primary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FadeInWidget(
                      duration: AppConstants.mediumAnimation,
                      child: AppLogoWhiteWidget(
                        width: logoSize,
                        height: logoSize,
                      ),
                    ),
                    24.ht,
                    FadeInWidget(
                      delay: const Duration(milliseconds: 150),
                      child: Text(
                        AppConstants.appName,
                        style: context.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                    12.ht,
                    FadeInWidget(
                      delay: const Duration(milliseconds: 200),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 32.w),
                        child: Text(
                          'Join us today and get started\nwith your new account.',
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: AppColors.white.withValues(alpha: 0.85),
                            height: 1.7,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    36.ht,
                    // Decorative page indicator dots
                    FadeInWidget(
                      delay: const Duration(milliseconds: 250),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(3, (i) {
                          return AnimatedContainer(
                            duration: AppConstants.shortAnimation,
                            width: i == 0 ? 24 : 8,
                            height: 8,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              color: i == 0
                                  ? AppColors.white
                                  : AppColors.white.withValues(alpha: 0.4),
                              borderRadius: BorderRadius.circular(
                                AppConstants.borderRadius,
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Right: Form Panel ──────────────────────────────────────────
          Expanded(
            child: Container(
              color: context.colorScheme.surface,
              child: SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppConstants.hPadding * 2,
                    vertical: AppConstants.vPadding,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            32.ht,

                            // ── Title ─────────────────────────────────────
                            FadeInWidget(
                              delay: const Duration(milliseconds: 100),
                              child: Text(
                                'Create Account',
                                style:
                                    context.textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: context.colorScheme.onSurface,
                                ),
                              ),
                            ),
                            8.ht,
                            FadeInWidget(
                              delay: const Duration(milliseconds: 150),
                              child: Text(
                                'Fill in the details below to get started.',
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: AppColors.lightSubText,
                                ),
                              ),
                            ),

                            28.ht,

                            // ── Full Name ──────────────────────────────────
                            FadeInWidget(
                              delay: const Duration(milliseconds: 200),
                              child: CustomTextField(
                                controller: _nameController,
                                title: 'Full Name',
                                hint: 'Enter your full name',
                                prefixIcon: Icons.person_outline_rounded,
                                fieldType: TextFieldType.name,
                              ),
                            ),

                            16.ht,

                            // ── Password ───────────────────────────────────
                            FadeInWidget(
                              delay: const Duration(milliseconds: 250),
                              child: CustomTextField(
                                controller: _passwordController,
                                title: 'Password',
                                hint: 'Enter your password',
                                prefixIcon: Icons.lock_outline_rounded,
                                fieldType: TextFieldType.password,
                                obscureText: _obscurePassword,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: AppColors.lightSubText,
                                  ),
                                  onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  ),
                                ),
                              ),
                            ),

                            16.ht,

                            // ── Country ────────────────────────────────────
                            FadeInWidget(
                              delay: const Duration(milliseconds: 300),
                              child: CustomTextField(
                                controller: _countryController,
                                title: 'Country',
                                hint: 'Enter your country',
                                prefixIcon: Icons.public_rounded,
                                fieldType: TextFieldType.text,
                                customValidator: (v) =>
                                    (v == null || v.trim().isEmpty)
                                        ? 'Country is required'
                                        : null,
                              ),
                            ),

                            32.ht,

                            // ── Signup Button ──────────────────────────────
                            FadeInWidget(
                              delay: const Duration(milliseconds: 350),
                              child: Consumer<SignupProvider>(
                                builder: (_, provider, child) => AnimatedButton(
                                  text: 'Create Account',
                                  icon: Icons.arrow_forward_rounded,
                                  isLoading: provider.isLoading,
                                  onPressed:
                                      provider.isLoading ? null : _onSignup,
                                ),
                              ),
                            ),

                            16.ht,

                            // ── Login redirect ─────────────────────────────
                            FadeInWidget(
                              delay: const Duration(milliseconds: 400),
                              child: Center(
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'Already have an account?',
                                      style:
                                          context.textTheme.bodySmall?.copyWith(
                                        color: AppColors.lightSubText,
                                      ),
                                    ),
                                    CustomTextButton(
                                      text: 'Log In',
                                      onPressed: () => context.pop(),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            24.ht,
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

