import 'package:flutter/material.dart';
import 'package:cleanarchitecturetemplate/features/signup/presentation/screens/signup_mobile.dart';
import 'package:cleanarchitecturetemplate/features/signup/presentation/screens/signup_tablet.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Use LayoutBuilder with a fixed pixel breakpoint — NOT isTablet
    // so it works correctly on desktop browsers too
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 800;
        return isWide ? const SignupTablet() : const SignupMobile();
      },
    );
  }
}
