import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/game_registry.dart';
import 'package:mr_white/mr_white_plugin.dart';  
import 'package:mock_game/mock_game_plugin.dart';

/// Holds the list of registered modular mini-games.
final availableGamesProvider = Provider<List<GameDefinition>>((ref) {
  return [
    MrWhitePlugin(),
    MockGamePlugin(),
  ];
});
