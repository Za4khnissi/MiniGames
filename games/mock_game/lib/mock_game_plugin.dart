import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:modular_minigames/registry/domain/game_registry.dart';

import 'presentation/mock_screen.dart';

class MockGamePlugin implements GameDefinition {
  @override
  String get id => 'mock_game';

  @override
  String get name => 'Coming Soon';

  @override
  String get description => 'A mock game to test dynamic loading.';

  @override
  IconData get icon => Icons.hourglass_empty;

  @override
  GoRoute get entryRoute => GoRoute(
    path: '/mock_game',
    builder: (context, state) => const MockScreen(),
  );

  @override
  List<GoRoute> get subRoutes => [];
}
