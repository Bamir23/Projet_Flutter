import 'game_state.dart';

class AwaleEngine {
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
    int hole = last;
    int gained = 0;

    while (state.opponent.ownsHole(hole) &&
        (state.board[hole] == 2 || state.board[hole] == 3)) {
      gained += state.board[hole];
      state.board[hole] = 0;
      hole--;
    }

    state.currentPlayer.capturedSeeds += gained;
    return gained;
  }
}
