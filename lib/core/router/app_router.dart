import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/playback/presentation/player_screen.dart';
import '../../features/programs/presentation/programs_screen.dart';
import '../../features/progress/presentation/progress_screen.dart';
import '../../features/quiz/presentation/quiz_screen.dart';
import '../../features/settings/presentation/debug_time_travel_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/today/presentation/today_screen.dart';
import '../db/app_database.dart';

final onboardingCompletedProvider = StreamProvider<bool>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.watchSettings().map((s) => s?.onboardingCompleted ?? false);
});

final appRouterProvider = Provider<GoRouter>((ref) {
  final onboardingAsync = ref.watch(onboardingCompletedProvider);

  return GoRouter(
    initialLocation: '/today',
    redirect: (context, state) {
      final completed = onboardingAsync.asData?.value;
      if (completed == null) return null;
      final isOnboarding = state.matchedLocation == '/onboarding';
      if (!completed && !isOnboarding) return '/onboarding';
      if (completed && isOnboarding) return '/today';
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => _MainNavShell(
          location: state.matchedLocation,
          child: child,
        ),
        routes: [
          GoRoute(
            path: '/today',
            builder: (context, state) => const TodayScreen(),
          ),
          GoRoute(
            path: '/programs',
            builder: (context, state) => ProgramsScreen(
              initialCreateArgs: state.extra as Map<String, dynamic>?,
            ),
          ),
          GoRoute(
            path: '/progress',
            builder: (context, state) => const ProgressScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/player/:chunkId',
        builder: (context, state) {
          final chunkId =
              int.parse(state.pathParameters['chunkId'] ?? '0');
          final extra = state.extra as Map<String, dynamic>? ?? const {};
          return PlayerScreen(
            programId: extra['programId'] as int? ?? 1,
            chunkId: chunkId,
            dateYmd: extra['dateYmd'] as String? ?? '2026-12-10',
            isLibrary: extra['isLibrary'] as bool? ?? false,
          );
        },
      ),
      GoRoute(
        path: '/quiz',
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? const {};
          return QuizScreen(
            programId: extra['programId'] as int? ?? 1,
            dateYmd: extra['dateYmd'] as String? ?? '2026-12-10',
            isWeekly: extra['isWeekly'] as bool? ?? false,
            chunkId: extra['chunkId'] as int?,
            coveredChunkIndices:
                (extra['coveredChunkIndices'] as List<dynamic>? ?? const [])
                    .cast<int>(),
          );
        },
      ),
      GoRoute(
        path: '/settings/time-travel',
        builder: (context, state) => const DebugTimeTravelScreen(),
      ),
    ],
  );
});

class _MainNavShell extends StatelessWidget {
  const _MainNavShell({
    required this.location,
    required this.child,
  });

  final String location;
  final Widget child;

  int get _currentIndex {
    if (location.startsWith('/programs')) return 1;
    if (location.startsWith('/progress')) return 2;
    if (location.startsWith('/settings')) return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (idx) {
          switch (idx) {
            case 0:
              context.go('/today');
            case 1:
              context.go('/programs');
            case 2:
              context.go('/progress');
            case 3:
              context.go('/settings');
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.local_fire_department_outlined),
            selectedIcon: Icon(Icons.local_fire_department_rounded),
            label: 'Today',
          ),
          NavigationDestination(
            icon: Icon(Icons.playlist_play_outlined),
            selectedIcon: Icon(Icons.playlist_play_rounded),
            label: 'Programs',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings_rounded),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
