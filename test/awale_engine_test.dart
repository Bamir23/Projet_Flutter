import 'package:flutter_test/flutter_test.dart';
import 'package:projet_flutter/engine/awale_engine.dart';
import 'package:projet_flutter/engine/game_state.dart';
import 'package:projet_flutter/engine/player.dart';

GameState newGame() => GameState(
      south: Player(side: PlayerSide.sud, name: 'Joueur 1'),
      north: Player(side: PlayerSide.nord, name: 'Joueur 2'),
    );

void main() {
  agreementTests();
  feedTests();
  playTests();
  grandSlamTests();
  captureTests();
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

void captureTests() {
  test('Rafle sur les trous 8, 7 et 6', () {
    final game = newGame();
    game.board.setAll(3, [5, 3, 2, 1, 2, 1]);
    final engine = AwaleEngine();

    final last = engine.sow(game, 3);
    final gained = engine.capture(game, last);

    expect(gained, 7);
    expect(game.south.capturedSeeds, 7);
    expect(game.board.sublist(3, 9), [0, 4, 3, 0, 0, 0]);
  });
}

void grandSlamTests() {
  test('Grand chelem : rien n\'est capturé', () {
    final game = newGame();
    game.board.setAll(6, [2, 3, 0, 0, 0, 0]);

    expect(AwaleEngine().capture(game, 7), 0);
    expect(game.board.sublist(6), [2, 3, 0, 0, 0, 0]);
  });

  test('Il reste des graines : la capture est valable', () {
    final game = newGame();
    game.board.setAll(6, [2, 3, 0, 4, 0, 0]);

    expect(AwaleEngine().capture(game, 7), 5);
    expect(game.board.sublist(6), [0, 0, 0, 4, 0, 0]);
  });
}

void playTests() {
  test('Atteindre 25 graines termine la partie', () {
    final game = newGame();
    game.south.capturedSeeds = 23;
    game.board[5] = 1;
    game.board[6] = 2;

    expect(AwaleEngine().play(game, 5), 3);
    expect(game.south.capturedSeeds, 26);
    expect(game.isOver, isTrue);
    expect(game.turn, PlayerSide.sud);
  });

  test('Sous 25 graines, la main passe à Nord', () {
    final game = newGame();
    game.south.capturedSeeds = 20;
    game.board[5] = 1;
    game.board[6] = 1;

    expect(AwaleEngine().play(game, 5), 2);
    expect(game.south.capturedSeeds, 22);
    expect(game.isOver, isFalse);
    expect(game.turn, PlayerSide.nord);
  });
}

void feedTests() {
  test('On est obligé de nourrir l\'adversaire', () {
    final game = newGame();
    game.board.setAll(0, [0, 0, 3, 0, 1, 4, 0, 0, 0, 0, 0, 0]);

    expect(AwaleEngine().legalMoves(game), [5]);
  });

  test('Impossible de nourrir : la partie s\'arrête', () {
    final game = newGame();
    game.turn = PlayerSide.nord;
    game.south.capturedSeeds = 22;
    game.north.capturedSeeds = 23;
    game.board.setAll(0, [0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1]);
    final engine = AwaleEngine();

    engine.play(game, 11);

    expect(game.isOver, isTrue);
    expect(game.south.capturedSeeds, 25);
    expect(engine.winner(game), game.south);
  });
}

void agreementTests() {
  test('Arrêt d\'un commun accord avec égalité', () {
    final game = newGame();
    game.south.capturedSeeds = 22;
    game.north.capturedSeeds = 21;
    game.board.setAll(0, [0, 0, 2, 0, 0, 0, 0, 0, 3, 0, 0, 0]);
    final engine = AwaleEngine();

    engine.endByAgreement(game);

    expect(game.south.capturedSeeds, 24);
    expect(game.north.capturedSeeds, 24);
    expect(game.isOver, isTrue);
    expect(engine.winner(game), isNull);
  });
}
