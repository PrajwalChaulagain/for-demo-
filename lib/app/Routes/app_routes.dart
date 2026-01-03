import 'package:flutter/material.dart';
import 'package:shopsphere/screens/splash/splash_screen.dart';
import 'package:shopsphere/screens/onboarding/onboarding_screen.dart';
import 'package:shopsphere/screens/auth/login_screen.dart';
import 'package:shopsphere/screens/auth/register_screen.dart';
import 'package:shopsphere/screens/Home/home_screen.dart';


class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';

  static final Map<String, WidgetBuilder> routes = {
    splash: (context) => SplashScreen(),
    onboarding: (context) => OnboardingScreen(),
    login: (context) => LoginScreen(),
    register: (context) => RegisterScreen(),
    home: (context) => HomeScreen(),
  };
}