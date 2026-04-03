enum GamePhase {
  setup,
  roleDistribution,
  discussion,
  voting,
  gameOver,
}

enum Role {
  civilian,
  mrWhite,
  imposter,
}

class WordThemes {
  final String theme;
  final String primaryWord;
  final String imposterWord;

  const WordThemes({
    required this.theme,
    required this.primaryWord,
    required this.imposterWord,
  });
}

enum PlayerStatus {
  active,
  eliminated,
}

class Player {
  final String id;
  final String name;
  final Role role;
  final PlayerStatus status;
  final int score;

  const Player({
    required this.id,
    required this.name,
    required this.role,
    this.status = PlayerStatus.active,
    this.score = 0,
  });

  Player copyWith({
    String? id,
    String? name,
    Role? role,
    PlayerStatus? status,
    int? score,
  }) {
    return Player(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      status: status ?? this.status,
      score: score ?? this.score,
    );
  }
}

class GameSession {
  final String sessionId;
  final List<Player> players;
  final GamePhase currentPhase;
  final String targetWord;
  final String imposterWord;
  final int customCivilianCount;
  final int customMrWhiteCount;
  final int customImposterCount;

  const GameSession({
    required this.sessionId,
    this.players = const [],
    this.currentPhase = GamePhase.setup,
    this.targetWord = '',
    this.imposterWord = '',
    this.customCivilianCount = 4,
    this.customMrWhiteCount = 1,
    this.customImposterCount = 0,
  });

  GameSession copyWith({
    String? sessionId,
    List<Player>? players,
    GamePhase? currentPhase,
    String? targetWord,
    String? imposterWord,
    int? customCivilianCount,
    int? customMrWhiteCount,
    int? customImposterCount,
  }) {
    return GameSession(
      sessionId: sessionId ?? this.sessionId,
      players: players ?? this.players,
      currentPhase: currentPhase ?? this.currentPhase,
      targetWord: targetWord ?? this.targetWord,
      imposterWord: imposterWord ?? this.imposterWord,
      customCivilianCount: customCivilianCount ?? this.customCivilianCount,
      customMrWhiteCount: customMrWhiteCount ?? this.customMrWhiteCount,
      customImposterCount: customImposterCount ?? this.customImposterCount,
    );
  }
}
