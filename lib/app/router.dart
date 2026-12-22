import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/collection/presentation/collection_screen.dart';
import '../features/collection/presentation/reward_screen.dart';
import '../features/library/presentation/library_screen.dart';
import '../features/map/presentation/map_screen.dart';
import '../features/map/presentation/province_screen.dart';
import '../features/minigame/sequence/sequence_screen.dart';
import '../features/profile/presentation/new_profile_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/quiz/presentation/quiz_screen.dart';
import '../features/reader/presentation/reader_screen.dart';
import '../features/story/presentation/story_detail_screen.dart';
import 'home_shell.dart';

/// Rute aplikasi (AGENTS.md bagian 8).
final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const ProfileScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) =>
            HomeShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/map',
              builder: (context, state) => const MapScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/library',
              builder: (context, state) => const LibraryScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/collection',
              builder: (context, state) => const CollectionScreen(),
            ),
          ]),
        ],
      ),
      GoRoute(
        path: '/profile/new',
        builder: (context, state) => const NewProfileScreen(),
      ),
      GoRoute(
        path: '/province/:provinceId',
        builder: (context, state) =>
            ProvinceScreen(provinceId: state.pathParameters['provinceId']!),
      ),
      GoRoute(
        path: '/story/:storyId',
        builder: (context, state) =>
            StoryDetailScreen(storyId: state.pathParameters['storyId']!),
      ),
      GoRoute(
        path: '/story/:storyId/read',
        builder: (context, state) =>
            ReaderScreen(storyId: state.pathParameters['storyId']!),
      ),
      GoRoute(
        path: '/story/:storyId/minigame/:pageId',
        builder: (context, state) => SequenceScreen(
          storyId: state.pathParameters['storyId']!,
          pageId: state.pathParameters['pageId']!,
        ),
      ),
      GoRoute(
        path: '/story/:storyId/quiz',
        builder: (context, state) =>
            QuizScreen(storyId: state.pathParameters['storyId']!),
      ),
      GoRoute(
        path: '/story/:storyId/reward',
        builder: (context, state) =>
            RewardScreen(storyId: state.pathParameters['storyId']!),
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
