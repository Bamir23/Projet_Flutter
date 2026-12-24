import 'package:flutter_test/flutter_test.dart';
import 'package:projet_flutter/engine/game_state.dart';
import 'package:projet_flutter/engine/player.dart';

void main() {
  test('Une nouvelle partie est bien préparée', () {
    final game = GameState(
      south: Player(side: PlayerSide.sud, name: 'Joueur 1'),
      north: Player(side: PlayerSide.nord, name: 'Joueur 2'),
    );
    expect(game.board.length, 12);
    expect(game.board.every((seeds) => seeds == 4), isTrue);
    expect(game.currentPlayer, game.south);
    expect(game.opponent, game.north);
    expect(game.isOver, isFalse);
  });
}
