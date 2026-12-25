
import 'package:material_ui/material_ui.dart';

class GameHole extends StatelessWidget {
  final int seeds;
  final VoidCallback onTap;

  const GameHole({
    super.key,
    required this.seeds,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 55,
        height: 55,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              Color(0xFF4A2818),
              Color(0xFF9B633D),
              Color(0xFFD19A65),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 5,
              offset: Offset(2, 3),
            ),
          ],
        ),
        child: Center(
          child: Text(
            '$seeds',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
