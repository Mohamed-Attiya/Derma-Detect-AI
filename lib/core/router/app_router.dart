import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:skin_disease_detect/features/onBoarding/presentation/views/onBoarding_view.dart';
import 'package:skin_disease_detect/features/splash/presentation/views/splash_view.dart';
import 'package:skin_disease_detect/features/home/presentation/views/home_view.dart';
// Import other views as needed

@singleton
class AppRouter {
  final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeView(),
      ),
      // Add more routes here
    ],
  );
}
