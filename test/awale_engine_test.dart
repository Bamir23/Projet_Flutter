import 'package:flutter_test/flutter_test.dart';
import 'package:projet_flutter/engine/awale_engine.dart';
import 'package:projet_flutter/engine/game_state.dart';
import 'package:projet_flutter/engine/player.dart';

GameState newGame() => GameState(
      south: Player(side: PlayerSide.sud, name: 'Joueur 1'),
      north: Player(side: PlayerSide.nord, name: 'Joueur 2'),
    );

void main() {
  test('Le semis revient au trou 0 après le trou 11', () {
    final game = newGame();
    game.turn = PlayerSide.nord;
    game.board[9] = 5;

    final last = AwaleEngine().sow(game, 9);

    expect(last, 2);
    expect(game.board[9], 0);
    for (final hole in [10, 11, 0, 1, 2]) {
      expect(game.board[hole], 5);
    }
  });

  test('Avec 12 graines, on saute le trou de départ', () {
    final game = newGame();
    game.board[0] = 12;

    final last = AwaleEngine().sow(game, 0);

    expect(last, 1);
    expect(game.board[0], 0);
    expect(game.board[1], 6);
  });
}
