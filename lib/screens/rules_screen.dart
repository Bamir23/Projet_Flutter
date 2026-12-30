import 'package:material_ui/material_ui.dart';

import 'game_settings.dart';

/// Ecran des regles du jeu d'Awale.
///
/// Attendu par Charlene (interface principale) :
/// ```dart
/// Navigator.push(
///   context,
///   MaterialPageRoute(builder: (_) => const RulesScreen()),
/// );
/// ```
/// On peut aussi passer les parametres de la partie en cours :
/// ```dart
/// ModalRoute.of(context)?.settings.arguments as GameSettings?
/// ```
class RulesScreen extends StatefulWidget {
  /// Parametres de partie associes (optionnel) :
  /// permet d'afficher les regles adaptees (graines par case, score cible...).
  final GameSettings? settings;

  const RulesScreen({super.key, this.settings});

  @override
  State<RulesScreen> createState() => _RulesScreenState();
}

class _RulesScreenState extends State<RulesScreen> {
  GameSettings? _settings;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is GameSettings) {
      _settings = args;
    } else {
      _settings = widget.settings ?? GameSettings.defaultSettings;
    }
  }

  /// Regles affichees dans l'ecran.
  /// Elles utilisent les parametres de la partie pour etre toujours exactes.
  List<String> get _rules {
    final s = _settings ?? GameSettings.defaultSettings;
    return [
      'A chaque tour, le joueur prend toutes les graines d\'une de ses cases '
          'puis les distribue une par une dans les cases suivantes, '
          'dans le sens inverse des aiguilles d\'une montre (vers la droite).',
      'Si la derniere graine tombe dans une case de l\'adversaire '
          'contenant 2 ou 3 graines au total, le joueur capture '
          'ces graines (et celles des cases adverses precedentes '
          'si elles contiennent chacune 2 ou 3 graines).',
      'Les graines capturees sont mises de cote : elles forment le SCORE.',
      'Le premier joueur a atteindre ${s.winningScore} graines capturees '
          'remporte la partie.',
      s.forbidStarvation
          ? 'Un coup est interdit s\'il laisse l\'adversaire '
              'sans aucune graine a jouer.'
          : 'Il est permis de laisser l\'adversaire sans graines.',
      'La partie se termine quand un joueur atteint '
          '${s.winningScore} graines ou quand un seul camp '
          'possede encore des graines.',
    ];
  }

  @override
  Widget build(BuildContext context) {
    final s = _settings ?? GameSettings.defaultSettings;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Regles du jeu'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Comment jouer a l\'Awale ?',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Au depart : ${s.seedsPerHole} graines par case '
              'sur les 12 cases du plateau (soit ${s.totalSeeds} graines '
              'au total). Les 6 cases du bas appartiennent au Joueur 1, '
              'les 6 cases du haut au Joueur 2.',
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Les regles :',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    for (var i = 0; i < _rules.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${i + 1}. ',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(child: Text(_rules[i])),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              color: Colors.teal.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Exemple',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tu cliques sur ta case contenant 5 graines : '
                      'tu distribues 1 graine dans chacune des 5 cases '
                      'suivantes. Si la derniere graine tombe sur une '
                      'case adverse contenant alors 2 graines, tu les '
                      'captures et elles s\'ajoutent a ton score.',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
