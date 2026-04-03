import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:modular_minigames/registry/domain/game_registry.dart';

import 'presentation/setup_screen.dart';
import 'presentation/role_screen.dart';
import 'presentation/voting_screen.dart';

class MrWhitePlugin implements GameDefinition {
  @override
  String get id => 'mr_white';

  @override
  String get name => 'Mr. White';

  @override
  String get description => 'Find the imposter among the civilians before they guess the secret word!';

  @override
  IconData get icon => Icons.person_search;

  @override
  GoRoute get entryRoute => GoRoute(
    path: '/mr_white',
    builder: (context, state) => const SetupScreen(),
    routes: [
      GoRoute(
        path: 'roles',
        builder: (context, state) => const RoleScreen(),
      ),
      GoRoute(
        path: 'discussion',
        builder: (context, state) => const VotingScreen(),
      ),
    ],
  );

  @override
  List<GoRoute> get subRoutes => [];
}