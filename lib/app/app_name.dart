import '../core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/providers/theme_provider.dart';
import '../core/config/responsive_config.dart';
import 'package:cleanarchitecturetemplate/core/router/app_router.dart';
import 'package:cleanarchitecturetemplate/app/injection_container.dart';

class AppName extends StatelessWidget {
  const AppName({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => di<ThemeProvider>()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (_, themeProvider, _) {
          return MaterialApp.router(
            title: 'My App',
            debugShowCheckedModeBanner: false,

            // Themes
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeProvider.themeMode,

            // Router
            routerConfig: AppRouter.appRouter,

            // ResponsiveProvider is placed here so MediaQuery is available
            builder: (context, child) => ResponsiveProvider(
              mobileSize: const Size(360, 800),
              tabletSize: const Size(800, 1280),
              isDebugPrint: true,
              child: child!,
            ),
          );
        },
      ),
    );
  }
}
