enum PlayerSide { sud, nord }

class Player {
  final PlayerSide side;
  final String name;
  int capturedSeeds = 0;

  Player({required this.side, required this.name});

  int get firstHole => side == PlayerSide.sud ? 0 : 6;
  int get lastHole => firstHole + 5;

  bool ownsHole(int index) => index >= firstHole && index <= lastHole;
}
