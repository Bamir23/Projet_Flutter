
import 'package:material_ui/material_ui.dart';
import 'game_hole.dart';
import 'score_board.dart';

class GameBoard extends StatelessWidget {
  final List<int> topSeeds;
  final List<int> bottomSeeds;

  final int topScore;
  final int bottomScore;

  final Function(int) onTopHoleTap;
  final Function(int) onBottomHoleTap;

  const GameBoard({
    super.key,
    required this.topSeeds,
    required this.bottomSeeds,
    required this.topScore,
    required this.bottomScore,
    required this.onTopHoleTap,
    required this.onBottomHoleTap,
  });

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color(0xFFC58B55),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: const Color(0xFF5A321E),
            width: 5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ScoreBoard(
              playerName: 'J1',
              score: bottomScore,
            ),

            const SizedBox(width: 12),

            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(6, (index) {
                    return Padding(
                      padding: const EdgeInsets.all(3),
                      child: GameHole(
                        seeds: topSeeds[index],
                        onTap: () => onTopHoleTap(index),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 12),

                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(6, (index) {
                    return Padding(
                      padding: const EdgeInsets.all(3),
                      child: GameHole(
                        seeds: bottomSeeds[index],
                        onTap: () => onBottomHoleTap(index),
                      ),
                    );
                  }),
                ),
              ],
            ),

            const SizedBox(width: 12),

            ScoreBoard(
              playerName: 'J2',
              score: topScore,
            ),
          ],
        ),
      ),
    );
  }
}
