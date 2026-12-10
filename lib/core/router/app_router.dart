import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../constants.dart';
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
        builder: (context, state) => const _PlaceholderScreen(
          title: '${AppConstants.appName} — Onboarding',
        ),
      ),
      GoRoute(
        path: '/today',
        builder: (context, state) => const _PlaceholderScreen(
          title: AppConstants.appName,
        ),
      ),
      GoRoute(
        path: '/player/:chunkId',
        builder: (context, state) => _PlaceholderScreen(
          title: 'Player (${state.pathParameters['chunkId']})',
        ),
      ),
      GoRoute(
        path: '/quiz',
        builder: (context, state) => const _PlaceholderScreen(title: 'Quiz'),
      ),
      GoRoute(
        path: '/programs',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Programs'),
      ),
      GoRoute(
        path: '/progress',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Progress'),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Settings'),
      ),
      GoRoute(
        path: '/settings/time-travel',
        builder: (context, state) =>
            const _PlaceholderScreen(title: 'Debug Time Travel'),
      ),
    ],
  );
});

class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.local_fire_department_rounded,
              size: 64,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ],
        ),
      ),
    );
  }
}
