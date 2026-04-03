import 'package:flutter_test/flutter_test.dart';
import 'package:mr_white/domain/game_controller.dart';
import 'package:mr_white/domain/models.dart';

void main() {
  group('GameController win condition tests', () {
    test('Civilians win if all Mr. Whites and Imposters are eliminated', () {
      final controller = GameController();
      controller.setupGame(
        playerNames: ['Alice', 'Bob', 'Charlie', 'Dave'],
        civilianCount: 2,
        mrWhiteCount: 1,
        imposterCount: 1,
      );

      controller.startVoting(); // Advance to voting

      // Use a getter for state since testing via StateNotifier might need .state
      final mrWhite = controller.debugState.players.firstWhere((p) => p.role == Role.mrWhite);
      final imposter = controller.debugState.players.firstWhere((p) => p.role == Role.imposter);

      // Eliminate Mr. White
      controller.votePlayer(mrWhite.id);
      expect(controller.debugState.currentPhase, GamePhase.voting);

      // Eliminate Imposter
      controller.votePlayer(imposter.id);
      expect(controller.debugState.currentPhase, GamePhase.gameOver);
    });
  });
}
