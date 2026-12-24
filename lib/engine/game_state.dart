import 'player.dart';

class GameState {
  final List<int> board;
  final Player south;
  final Player north;
  PlayerSide turn = PlayerSide.sud;
  bool isOver = false;

  GameState({required this.south, required this.north})
      : board = List.filled(12, 4);

  Player get currentPlayer => turn == PlayerSide.sud ? south : north;
  Player get opponent => turn == PlayerSide.sud ? north : south;
}
