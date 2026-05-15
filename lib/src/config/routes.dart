import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../features/auth/screens/splash_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/signup_screen.dart';
import '../features/auth/screens/onboarding_screen.dart';
import '../features/home/screens/home_screen.dart';
import '../features/schemes/screens/scheme_listing_screen.dart';
import '../features/schemes/screens/scheme_details_screen.dart';
import '../features/eligibility/screens/eligibility_checker_screen.dart';
import '../features/notifications/screens/notifications_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import '../features/chatbot/screens/chatbot_screen.dart';
import '../features/tracker/screens/application_tracker_screen.dart';

// Define routes as constants
class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String schemeList = '/schemes';
  static const String schemeDetail = '/scheme-detail/:id';
  static const String eligibility = '/eligibility';
  static const String notifications = '/notifications';
  static const String profile = '/profile';
  static const String chatbot = '/chatbot';
  static const String tracker = '/tracker';
}

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.schemeList,
        builder: (context, state) => const SchemeListingScreen(),
      ),
      GoRoute(
        path: '/scheme-detail/:id',
        builder: (context, state) {
          final schemeId = state.pathParameters['id']!;
          return SchemeDetailsScreen(schemeId: schemeId);
        },
      ),
      GoRoute(
        path: AppRoutes.eligibility,
        builder: (context, state) => const EligibilityCheckerScreen(),
      ),
      GoRoute(
        path: AppRoutes.notifications,
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: AppRoutes.chatbot,
        builder: (context, state) => const ChatbotScreen(),
      ),
      GoRoute(
        path: AppRoutes.tracker,
        builder: (context, state) => const ApplicationTrackerScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Error')),
      body: Center(
        child: Text('Page not found: ${state.error}'),
      ),
    ),
  );
});
