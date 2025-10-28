import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/home_screen.dart';
import 'screens/quiz_detail_screen.dart';
import 'screens/question_screen.dart';
import 'screens/submit_screen.dart';
import 'screens/result_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';

class Routes {
  // Route names
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String auth = '/auth';
  static const String home = '/home';
  static const String quizDetail = '/quiz-detail';
  static const String question = '/question';
  static const String submit = '/submit';
  static const String result = '/result';
  static const String leaderboard = '/leaderboard';
  static const String profile = '/profile';
  static const String settingsRoute = '/settings';

  // Route Generator
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments as Map<String, dynamic>?;

    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());

      case auth:
        return MaterialPageRoute(builder: (_) => const AuthScreen());

      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case quizDetail:
        return MaterialPageRoute(builder: (_) => QuizDetailScreen(data: args));

      case question:
        return MaterialPageRoute(builder: (_) => QuestionScreen(data: args));

      case submit:
        return MaterialPageRoute(builder: (_) => SubmitScreen(data: args));

      case result:
        return MaterialPageRoute(builder: (_) => ResultScreen(data: args));

      case leaderboard:
        return MaterialPageRoute(builder: (_) => const LeaderboardScreen());

      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case settingsRoute:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());

      default:
        return _errorRoute();
    }
  }

  // Optional: Error Route (Fallback Screen)
  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        body: Center(
          child: Text(
            '⚠️ 404 – Page Not Found',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
