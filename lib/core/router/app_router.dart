import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../registry/application/providers.dart';
import '../../features/hub/presentation/hub_screen.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  final availableGames = ref.watch(availableGamesProvider);

  // Collect all game-specific routes
  final gameRoutes = availableGames.map((game) => game.entryRoute).toList();
  final subRoutes = availableGames.expand((game) => game.subRoutes).toList();

  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HubScreen(),
      ),
      ...gameRoutes,
      ...subRoutes,
    ],
  );
});
