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
}
