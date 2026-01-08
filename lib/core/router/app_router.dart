import 'package:go_router/go_router.dart';
import '../../domain/entities/audio_file.dart';
import '../../presentation/screens/audio_detail/audio_detail_screen.dart';
import '../../presentation/screens/history/history_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/import_audio/import_audio_screen.dart';
import '../../presentation/screens/onboarding/onboarding_screen.dart';
import '../../presentation/screens/permission/permission_screen.dart';
import '../../presentation/screens/recording/recording_screen_bloc.dart';
import '../../presentation/screens/settings/settings_screen.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import '../constants/app_constants.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppConstants.routeSplash,
    routes: [
      GoRoute(
        path: AppConstants.routeSplash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppConstants.routeOnboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppConstants.routePermission,
        builder: (context, state) => const PermissionScreen(),
      ),
      GoRoute(
        path: AppConstants.routeHome,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppConstants.routeRecording,
        builder: (context, state) => const RecordingScreenBloc(),
      ),
      GoRoute(
        path: AppConstants.routeHistory,
        builder: (context, state) => const HistoryScreen(),
      ),
      GoRoute(
        path: '/import-audio',
        builder: (context, state) => const ImportAudioScreen(),
      ),
      GoRoute(
        path: '/audio-detail',
        builder: (context, state) {
          final audioFile = state.extra as AudioFile?;
          return AudioDetailScreen(audioFile: audioFile);
        },
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}
