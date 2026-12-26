import 'game_state.dart';
import 'player.dart';

class AwaleEngine {
  /// Joue un tour complet et renvoie le nombre de graines capturées.
  int play(GameState state, int hole) {
    if (state.isOver) {
      throw StateError('La partie est terminée');
    }
    if (!legalMoves(state).contains(hole)) {
      throw ArgumentError('Coup interdit');
    }

    final int last = sow(state, hole);
    final int gained = capture(state, last);

    if (state.currentPlayer.capturedSeeds >= 25) {
      state.isOver = true;
    } else {
      state.turn =
          state.turn == PlayerSide.sud ? PlayerSide.nord : PlayerSide.sud;
      if (legalMoves(state).isEmpty) {
        _takeRow(state, state.currentPlayer);
        state.isOver = true;
      }
    }

    return gained;
  }

  /// Les joueurs arrêtent d'un commun accord : chacun prend sa rangée.
  void endByAgreement(GameState state) {
    if (state.isOver) return;
    _takeRow(state, state.south);
    _takeRow(state, state.north);
    state.isOver = true;
  }

  /// Les trous que le joueur actuel a le droit de jouer.
  List<int> legalMoves(GameState state) {
    if (state.isOver) return [];

    final player = state.currentPlayer;
    final bool mustFeed = _seedsInRow(state, state.opponent) == 0;
    final List<int> moves = [];

    for (int hole = player.firstHole; hole <= player.lastHole; hole++) {
      final int seeds = state.board[hole];
      if (seeds == 0) continue;
      // Le coup reste dans ma rangée : il ne nourrit pas l'adversaire.
      if (mustFeed && seeds <= player.lastHole - hole) continue;
      moves.add(hole);
    }

    return moves;
  }

  /// Le gagnant, ou null si la partie continue ou s'il y a égalité.
  Player? winner(GameState state) {
    final int south = state.south.capturedSeeds;
    final int north = state.north.capturedSeeds;
    if (!state.isOver || south == north) return null;
    return south > north ? state.south : state.north;
  }

  /// Sème les graines du trou choisi et renvoie le dernier trou servi.
  int sow(GameState state, int hole) {
    if (!state.currentPlayer.ownsHole(hole) || state.board[hole] == 0) {
      throw ArgumentError('Coup interdit');
    }

    int seeds = state.board[hole];
    state.board[hole] = 0;
    int current = hole;

    while (seeds > 0) {
      current = (current + 1) % 12;
      if (current != hole) {
        state.board[current]++;
        seeds--;
      }
    }

    return current;
  }

  /// Capture à partir du dernier trou servi et renvoie le nombre de graines prises.
  int capture(GameState state, int last) {
    final opponent = state.opponent;
    final List<int> targets = [];
    int hole = last;
    int gained = 0;

    while (opponent.ownsHole(hole) &&
        (state.board[hole] == 2 || state.board[hole] == 3)) {
      targets.add(hole);
      gained += state.board[hole];
      hole--;
    }

    // Grand chelem : on ne capture rien.
    if (gained == _seedsInRow(state, opponent)) return 0;

    for (final target in targets) {
      state.board[target] = 0;
    }
    state.currentPlayer.capturedSeeds += gained;
    return gained;
  }

  int _seedsInRow(GameState state, Player player) => state.board
      .sublist(player.firstHole, player.lastHole + 1)
      .fold(0, (sum, seeds) => sum + seeds);

  /// Le joueur ajoute les graines de sa rangée à son score.
  void _takeRow(GameState state, Player player) {
    player.capturedSeeds += _seedsInRow(state, player);
    state.board.fillRange(player.firstHole, player.lastHole + 1, 0);
  }
}
