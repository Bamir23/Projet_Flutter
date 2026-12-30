
import 'package:material_ui/material_ui.dart';
import 'widgets/game_board.dart';

void main() {
  runApp(const AwaleApp());
}

class AwaleApp extends StatelessWidget {
  const AwaleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Awalé',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9B633D),
        ),
      ),
      home: const GamePage(),
    );
  }
}

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF3B2314),
      appBar: AppBar(
        title: const Text(
          'AWALÉ',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF9B633D),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: GameBoard(
          topSeeds: const [4, 4, 4, 4, 4, 4],
          bottomSeeds: const [4, 4, 4, 4, 4, 4],
          topScore: 0,
          bottomScore: 0,
          onTopHoleTap: (index) {
            debugPrint('Case supérieure sélectionnée : $index');
          },
          onBottomHoleTap: (index) {
            debugPrint('Case inférieure sélectionnée : $index');
          },
        ),
      ),
    );
  }
}
