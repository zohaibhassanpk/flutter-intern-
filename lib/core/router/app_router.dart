import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:cleanarchitecturetemplate/app/injection_container.dart';
import 'package:cleanarchitecturetemplate/core/router/route_names.dart';
import 'package:cleanarchitecturetemplate/core/router/route_transitions.dart';
import 'package:cleanarchitecturetemplate/features/signup/providers/signup_provider.dart';
import 'package:cleanarchitecturetemplate/features/signup/presentation/screens/signup_screen.dart';

class AppRouter {
  static final GoRouter appRouter = GoRouter(
    initialLocation: RouteNames.splash,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: RouteNames.splash,
        name: 'splash',
        // Redirect straight to signup until a real SplashScreen is created
        redirect: (context, state) => RouteNames.signup,
      ),
      GoRoute(
        path: RouteNames.onboarding,
        name: 'onboarding',
        // TODO: replace with real OnboardingScreen
        builder: (context, state) => const Scaffold(
          body: Center(child: Text('Onboarding')),
        ),
      ),
      GoRoute(
        path: RouteNames.signup,
        name: 'signup',
        pageBuilder: (context, state) => RouteTransitions.slideFromRight(
          state: state,
          child: ChangeNotifierProvider(
            create: (_) => di<SignupProvider>(),
            child: const SignupScreen(),
          ),
        ),
      ),
    ],
    // Error page
    errorPageBuilder: (context, state) => MaterialPage(
      key: state.pageKey,
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 64, color: Colors.red),
              const SizedBox(height: 16),
              Text('Error: ${state.error}'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => context.go(RouteNames.splash),
                child: Text('Go Home'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

// Navigation Example
// context.push(RoutesNames.login);
