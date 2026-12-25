import 'game_state.dart';
import 'player.dart';

class AwaleEngine {
  /// Joue un tour complet et renvoie le nombre de graines capturées.
  int play(GameState state, int hole) {
    if (state.isOver) {
      throw StateError('La partie est terminée');
    }

    final int last = sow(state, hole);
    final int gained = capture(state, last);

    if (state.currentPlayer.capturedSeeds >= 25) {
      state.isOver = true;
    } else {
      state.turn =
          state.turn == PlayerSide.sud ? PlayerSide.nord : PlayerSide.sud;
    }

    return gained;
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

    // 1. Repérer les trous de la rafle, sans les vider.
    while (opponent.ownsHole(hole) &&
        (state.board[hole] == 2 || state.board[hole] == 3)) {
      targets.add(hole);
      gained += state.board[hole];
      hole--;
    }

    // 2. Compter toutes les graines de l'adversaire.
    final int total = state.board
        .sublist(opponent.firstHole, opponent.lastHole + 1)
        .fold(0, (sum, seeds) => sum + seeds);

    // 3. Grand chelem : on ne capture rien.
    if (gained == total) return 0;

    for (final target in targets) {
      state.board[target] = 0;
    }
    state.currentPlayer.capturedSeeds += gained;
    return gained;
  }
}
