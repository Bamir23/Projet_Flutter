import 'package:material_ui/material_ui.dart';

import 'game_settings.dart';

/// Ecran de fin de partie : affiche les scores finaux des joueurs.
///
/// Il recoit les scores et les parametres de la partie,
/// puis propose de rejouer (nouvelle partie) ou de retourner au menu.
///
/// Exemple d'utilisation (par Charlene / GameScreen) :
/// ```dart
/// Navigator.pushReplacement(
///   context,
///   MaterialPageRoute(
///     builder: (_) => ResultScreen(
///       scorePlayerOne: 28,
///       scorePlayerTwo: 20,
///       settings: const GameSettings(),
///     ),
///   ),
/// );
/// ```
class ResultScreen extends StatelessWidget {
  /// Score final du joueur 1 (graines capturees).
  final int scorePlayerOne;

  /// Score final du joueur 2 (graines capturees).
  final int scorePlayerTwo;

  /// Parametres de la partie terminee (optionnel).
  final GameSettings? settings;

  /// Action appelee quand l'utilisateur veut rejouer une nouvelle partie.
  /// Si null, l'ecran retournera simplement a l'ecran precedent
  /// avec la valeur `true` pour signaler "nouvelle partie".
  final VoidCallback? onPlayAgain;

  const ResultScreen({
    super.key,
    required this.scorePlayerOne,
    required this.scorePlayerTwo,
    this.settings,
    this.onPlayAgain,
  });

  @override
  Widget build(BuildContext context) {
    final s = settings ?? GameSettings.defaultSettings;

    final String winner;
    final String message;
    if (scorePlayerOne > scorePlayerTwo) {
      winner = s.playerOneName;
      message = 'Victoire de ${s.playerOneName} !';
    } else if (scorePlayerTwo > scorePlayerOne) {
      winner = s.playerTwoName;
      message = 'Victoire de ${s.playerTwoName} !';
    } else {
      winner = 'Egalite';
      message = 'Match nul !';
    }

    final total = scorePlayerOne + scorePlayerTwo;
    final remaining = s.totalSeeds - total;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultats'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.emoji_events,
                size: 80,
                color: Colors.amber,
              ),
              const SizedBox(height: 16),
              Text(
                message,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                winner == 'Egalite'
                    ? 'Les deux joueurs terminent a egalite.'
                    : '$winner remporte la partie.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // ---- Carte des scores ----
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _ScoreRow(
                        label: s.playerOneName,
                        score: scorePlayerOne,
                        target: s.winningScore,
                        isWinner: winner == s.playerOneName,
                      ),
                      const Divider(height: 32),
                      _ScoreRow(
                        label: s.playerTwoName,
                        score: scorePlayerTwo,
                        target: s.winningScore,
                        isWinner: winner == s.playerTwoName,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Text(
                'Graines capturees au total : $total / ${s.totalSeeds}'
                '${remaining > 0 ? '  •  Restent sur le plateau : $remaining' : ''}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 32),

              // ---- Boutons ----
              ElevatedButton.icon(
                icon: const Icon(Icons.replay),
                label: const Text('Nouvelle partie'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                onPressed: () {
                  if (onPlayAgain != null) {
                    onPlayAgain!();
                  } else {
                    Navigator.of(context).pop(true);
                  }
                },
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                icon: const Icon(Icons.home),
                label: const Text('Retour au menu'),
                style: OutlinedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ligne de score d'un joueur dans la carte des resultats.
class _ScoreRow extends StatelessWidget {
  final String label;
  final int score;
  final int target;
  final bool isWinner;

  const _ScoreRow({
    required this.label,
    required this.score,
    required this.target,
    required this.isWinner,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: isWinner ? Colors.amber : Colors.grey.shade300,
          child: Icon(
            isWinner ? Icons.emoji_events : Icons.person,
            color: isWinner ? Colors.white : Colors.black54,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Objectif : $target graines',
                style: const TextStyle(color: Colors.black54),
              ),
            ],
          ),
        ),
        Text(
          '$score',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: isWinner ? Colors.teal : Colors.black87,
          ),
        ),
      ],
    );
  }
}
