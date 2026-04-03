import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'dart:math';
import 'models.dart';
import '../data/dictionary.dart';

class GameController extends StateNotifier<GameSession> {
  GameController() : super(const GameSession(sessionId: ''));

  void setupGame({
    required List<String> playerNames,
    required int civilianCount,
    required int mrWhiteCount,
    required int imposterCount,
  }) {
    if (playerNames.length < 3) return;

    final theme = Dictionary.getRandomTheme();
    final targetWord = theme.primaryWord;
    final imposterWord = theme.imposterWord;

    final roles = <Role>[];
    for (int i = 0; i < civilianCount; i++) roles.add(Role.civilian);
    for (int i = 0; i < mrWhiteCount; i++) roles.add(Role.mrWhite);
    for (int i = 0; i < imposterCount; i++) roles.add(Role.imposter);

    roles.shuffle(Random());

    final players = List<Player>.generate(playerNames.length, (index) {
      return Player(
        id: const Uuid().v4(),
        name: playerNames[index],
        role: roles[index],
      );
    });

    state = GameSession(
      sessionId: const Uuid().v4(),
      players: players,
      targetWord: targetWord,
      imposterWord: imposterWord,
      customCivilianCount: civilianCount,
      customMrWhiteCount: mrWhiteCount,
      customImposterCount: imposterCount,
      currentPhase: GamePhase.roleDistribution,
    );
  }

  void startDiscussion() {
    state = state.copyWith(currentPhase: GamePhase.discussion);
  }

  void startVoting() {
    state = state.copyWith(currentPhase: GamePhase.voting);
  }

  void votePlayer(String playerId) {
    final updatedPlayers = state.players.map((p) {
      if (p.id == playerId) {
        return p.copyWith(status: PlayerStatus.eliminated);
      }
      return p;
    }).toList();

    final active = updatedPlayers.where((p) => p.status == PlayerStatus.active);
    final activeMrWhite = active.where((p) => p.role == Role.mrWhite).length;
    final activeImposter = active.where((p) => p.role == Role.imposter).length;
    final activeCivilian = active.where((p) => p.role == Role.civilian).length;

    bool isGameOver = false;

    if (activeMrWhite == 0) {
      if (activeImposter == 0) {
        isGameOver = true; 
      } else if (activeImposter >= activeCivilian) {
        isGameOver = true; 
      }
    } else {
      if (activeMrWhite >= activeCivilian + activeImposter) {
        isGameOver = true; 
      }
    }

    state = state.copyWith(
      players: updatedPlayers,
      currentPhase: isGameOver ? GamePhase.gameOver : state.currentPhase,
    );
  }

  void resetGame() {
    state = const GameSession(sessionId: '');
  }
}

final gameControllerProvider =
    StateNotifierProvider<GameController, GameSession>((ref) {
  return GameController();
});
