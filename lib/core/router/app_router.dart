import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:khutwa/features/auth/presentation/screens/splash_screen.dart';
import 'package:khutwa/features/auth/presentation/screens/onboarding_screen.dart';
import 'package:khutwa/features/auth/presentation/screens/login_screen.dart';
import 'package:khutwa/features/auth/presentation/screens/signup_screen.dart';
import 'package:khutwa/features/home/presentation/screens/home_screen.dart';
import 'package:khutwa/features/tracking/presentation/screens/tracking_screen.dart';
import 'package:khutwa/features/stats/presentation/screens/stats_screen.dart';
import 'package:khutwa/features/community/presentation/screens/community_screen.dart';
import 'package:khutwa/features/profile/presentation/screens/profile_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/tracking',
        builder: (context, state) => const TrackingScreen(),
      ),
      GoRoute(
        path: '/stats',
        builder: (context, state) => const StatsScreen(),
      ),
      GoRoute(
        path: '/community',
        builder: (context, state) => const CommunityScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
});
