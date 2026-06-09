import 'package:flutter/material.dart';
import '../../screens/auth/welcome_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/auth/forgot_password_screen.dart';
import '../../screens/auth/admin_login_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/home/workout_detail_screen.dart';
import '../../screens/home/user_post_detail_screen.dart';
import '../../screens/training/training_screen.dart';
import '../../screens/training/empty_workout_screen.dart';
import '../../screens/training/create_routine_screen.dart';
import '../../screens/training/explore_routines_screen.dart';
import '../../screens/training/routine_detail_screen.dart';
import '../../screens/training/start_routine_screen.dart';
import '../../screens/training/exercise_selector_screen.dart';
import '../../screens/training/workout_history_screen.dart';
import '../../screens/profile/profile_screen.dart';
import '../../screens/profile/edit_profile_screen.dart';
import '../../screens/profile/statistics_screen.dart';
import '../../screens/profile/followers_screen.dart';
import '../../screens/profile/following_screen.dart';
import '../../screens/profile/achievements_screen.dart';
import '../../screens/settings/settings_screen.dart';
import '../../screens/settings/account_settings_screen.dart';
import '../../screens/settings/notification_settings_screen.dart';
import '../../screens/settings/workout_settings_screen.dart';
import '../../screens/settings/units_settings_screen.dart';
import '../../screens/settings/language_settings_screen.dart';
import '../../screens/settings/privacy_screen.dart';
import '../../screens/social/search_screen.dart';
import '../../screens/social/notifications_screen.dart';
import '../../screens/social/share_workout_screen.dart';

class AppRoutes {
  // Rutas como constantes
  static const String welcome = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String adminLogin = '/admin-login';
  static const String home = '/home';
  static const String workoutDetail = '/workout-detail';
  static const String userPostDetail = '/user-post-detail';
  static const String training = '/training';
  static const String emptyWorkout = '/empty-workout';
  static const String createRoutine = '/create-routine';
  static const String exploreRoutines = '/explore-routines';
  static const String routineDetail = '/routine-detail';
  static const String startRoutine = '/start-routine';
  static const String exerciseSelector = '/exercise-selector';
  static const String workoutHistory = '/workout-history';
  static const String profile = '/profile';
  static const String editProfile = '/edit-profile';
  static const String statistics = '/statistics';
  static const String followers = '/followers';
  static const String following = '/following';
  static const String achievements = '/achievements';
  static const String settings = '/settings';
  static const String accountSettings = '/account-settings';
  static const String notificationSettings = '/notification-settings';
  static const String workoutSettings = '/workout-settings';
  static const String unitsSettings = '/units-settings';
  static const String languageSettings = '/language-settings';
  static const String privacy = '/privacy';
  static const String search = '/search';
  static const String notifications = '/notifications';
  static const String shareWorkout = '/share-workout';

  // Generador de rutas usando if-else (más compatible)
  static Route<dynamic> generateRoute(RouteSettings settings) {
    final name = settings.name ?? '';
    
    // Rutas sin argumentos
    if (name == welcome) {
      return MaterialPageRoute(builder: (_) => const WelcomeScreen());
    }
    if (name == login) {
      return MaterialPageRoute(builder: (_) => const LoginScreen());
    }
    if (name == register) {
      return MaterialPageRoute(builder: (_) => const RegisterScreen());
    }
    if (name == forgotPassword) {
      return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());
    }
    if (name == adminLogin) {
      return MaterialPageRoute(builder: (_) => const AdminLoginScreen());
    }
    if (name == home) {
      return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
    if (name == training) {
      return MaterialPageRoute(builder: (_) => const TrainingScreen());
    }
    if (name == emptyWorkout) {
      return MaterialPageRoute(builder: (_) => const EmptyWorkoutScreen());
    }
    if (name == createRoutine) {
      return MaterialPageRoute(builder: (_) => const CreateRoutineScreen());
    }
    if (name == exploreRoutines) {
      return MaterialPageRoute(builder: (_) => const ExploreRoutinesScreen());
    }
    if (name == exerciseSelector) {
      return MaterialPageRoute(builder: (_) => const ExerciseSelectorScreen());
    }
    if (name == workoutHistory) {
      return MaterialPageRoute(builder: (_) => const WorkoutHistoryScreen());
    }
    if (name == profile) {
      return MaterialPageRoute(builder: (_) => const ProfileScreen());
    }
    if (name == editProfile) {
      return MaterialPageRoute(builder: (_) => const EditProfileScreen());
    }
    if (name == statistics) {
      return MaterialPageRoute(builder: (_) => const StatisticsScreen());
    }
    if (name == followers) {
      return MaterialPageRoute(builder: (_) => const FollowersScreen());
    }
    if (name == following) {
      return MaterialPageRoute(builder: (_) => const FollowingScreen());
    }
    if (name == achievements) {
      return MaterialPageRoute(builder: (_) => const AchievementsScreen());
    }
    if (name == settings) {
      return MaterialPageRoute(builder: (_) => const SettingsScreen());
    }
    if (name == accountSettings) {
      return MaterialPageRoute(builder: (_) => const AccountSettingsScreen());
    }
    if (name == notificationSettings) {
      return MaterialPageRoute(builder: (_) => const NotificationSettingsScreen());
    }
    if (name == workoutSettings) {
      return MaterialPageRoute(builder: (_) => const WorkoutSettingsScreen());
    }
    if (name == unitsSettings) {
      return MaterialPageRoute(builder: (_) => const UnitsSettingsScreen());
    }
    if (name == languageSettings) {
      return MaterialPageRoute(builder: (_) => const LanguageSettingsScreen());
    }
    if (name == privacy) {
      return MaterialPageRoute(builder: (_) => const PrivacyScreen());
    }
    if (name == search) {
      return MaterialPageRoute(builder: (_) => const SearchScreen());
    }
    if (name == notifications) {
      return MaterialPageRoute(builder: (_) => const NotificationsScreen());
    }

    // Rutas CON argumentos
    if (name == workoutDetail) {
      final args = settings.arguments as Map<String, dynamic>?;
      return MaterialPageRoute(
        builder: (_) => WorkoutDetailScreen(
          workoutId: args?['workoutId'] ?? '',
        ),
      );
    }
    if (name == userPostDetail) {
      final args = settings.arguments as Map<String, dynamic>?;
      return MaterialPageRoute(
        builder: (_) => UserPostDetailScreen(
          postId: args?['postId'] ?? '',
        ),
      );
    }
    if (name == routineDetail) {
      final args = settings.arguments as Map<String, dynamic>?;
      return MaterialPageRoute(
        builder: (_) => RoutineDetailScreen(
          routineId: args?['routineId'] ?? '',
        ),
      );
    }
    if (name == startRoutine) {
      final args = settings.arguments as Map<String, dynamic>?;
      return MaterialPageRoute(
        builder: (_) => StartRoutineScreen(
          routineId: args?['routineId'] ?? '',
        ),
      );
    }
    if (name == shareWorkout) {
      final args = settings.arguments as Map<String, dynamic>?;
      return MaterialPageRoute(
        builder: (_) => ShareWorkoutScreen(
          workoutId: args?['workoutId'] ?? '',
        ),
      );
    }

    // Ruta por defecto (404)
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        body: Center(
          child: Text(
            'Ruta no encontrada: $name',
            style: const TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}