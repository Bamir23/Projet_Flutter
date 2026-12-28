/// Parametres de la partie d'Awale.
///
/// Cette classe regroupe toutes les options choisies par l'utilisateur
/// AVANT de lancer une partie.
///
/// Elle est utilisee par :
/// - `rules_screen.dart`  (affichage des regles adaptees aux parametres)
/// - `result_screen.dart` (scores finaux de la partie)
/// - `game_screen.dart`   (les autres membres de l'equipe)
class GameSettings {
  /// Nombre de graines par case au depart.
  /// Regle officielle : 4.
  final int seedsPerHole;

  /// Nombre de graines a capturer pour gagner la partie.
  /// Regle officielle : 25 (sur 48 graines au total).
  final int winningScore;

  /// Vrai si les coups qui laissent l'adversaire sans graines
  /// doivent etre interdits (regle officielle : oui).
  final bool forbidStarvation;

  /// Noms des deux joueurs.
  final String playerOneName;
  final String playerTwoName;

  /// Mode de jeu termine : arretee des qu'un joueur atteint [winningScore]
  /// OU partie menee jusqu'au bout (toutes les graines jouees).
  /// false = on joue jusqu'au bout, le plus gros score gagne.
  final bool stopAtWinningScore;

  const GameSettings({
    this.seedsPerHole = 4,
    this.winningScore = 25,
    this.forbidStarvation = true,
    this.playerOneName = 'Joueur 1',
    this.playerTwoName = 'Joueur 2',
    this.stopAtWinningScore = true,
  });

  /// Parametres par defaut : regles officielles de l'Awale.
  static const GameSettings defaultSettings = GameSettings();

  /// Nombre total de graines distribuees au depart (12 cases x seedsPerHole).
  int get totalSeeds => 12 * seedsPerHole;

  @override
  bool operator ==(Object other) =>
      other is GameSettings &&
      other.seedsPerHole == seedsPerHole &&
      other.winningScore == winningScore &&
      other.forbidStarvation == forbidStarvation &&
      other.playerOneName == playerOneName &&
      other.playerTwoName == playerTwoName &&
      other.stopAtWinningScore == stopAtWinningScore;

  @override
  int get hashCode => Object.hash(
        seedsPerHole,
        winningScore,
        forbidStarvation,
        playerOneName,
        playerTwoName,
        stopAtWinningScore,
      );

  @override
  String toString() => 'GameSettings('
      'seedsPerHole: $seedsPerHole, '
      'winningScore: $winningScore, '
      'forbidStarvation: $forbidStarvation, '
      'playerOneName: $playerOneName, '
      'playerTwoName: $playerTwoName, '
      'stopAtWinningScore: $stopAtWinningScore)';
}
