import 'package:flutter/material.dart';

import '../../features/auth/presentation/screens/auth/sign_up/signup_screen.dart';
import '../../features/auth/presentation/screens/home_screen.dart';
import '../../features/auth/presentation/screens/auth/login/login_screen.dart';
import '../../features/auth/presentation/screens/onboarding/on_boarding_screen.dart';

import 'app_routes.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.onboarding:
        return MaterialPageRoute(
          builder: (context) => OnboardingScreen(
            onFinished: () {
              // TODO: IF LOGGED IN THEN GO TO HOME SCREEN (USE LOCAL STORAGE) ELSE GO TO LOGIN SCREEN
              Navigator.pushReplacementNamed(
                context,
                AppRoutes.home,
              );
            },
            onLogin: () {
              Navigator.pushNamed(
                context,
                AppRoutes.login,
              );
            },
          ),
        );

      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );

      case AppRoutes.signup:
        return MaterialPageRoute(
          builder: (_) => const SignupScreen(),
        );

      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(
              child: Text('Page not found'),
            ),
          ),
        );
    }
  }
}