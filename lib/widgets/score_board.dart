
import 'package:material_ui/material_ui.dart';

class ScoreBoard extends StatelessWidget {
  final String playerName;
  final int score;

  const ScoreBoard({
    super.key,
    required this.playerName,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 65,
      height: 145,
      decoration: BoxDecoration(
        color: const Color(0xFF9B633D),
        borderRadius: BorderRadius.circular(35),
        border: Border.all(
          color: const Color(0xFF5A321E),
          width: 3,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            playerName,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '$score',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
