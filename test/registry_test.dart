import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:modular_minigames/registry/application/providers.dart';

void main() {
  test('availableGamesProvider should contain Mr. White and MockGame plugins', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    // Read the list of available games from the provider
    final games = container.read(availableGamesProvider);
    
    // We expect exactly 2 plugins injected
    expect(games.length, 2);
    
    // Validate their IDs
    expect(games[0].id, 'mr_white');
    expect(games[1].id, 'mock_game');
    
    // Validate their Names
    expect(games[0].name, 'Mr. White');
    expect(games[1].name, 'Coming Soon');
  });
}
