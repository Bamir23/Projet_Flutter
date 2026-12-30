// Test des fonctionnalités complémentaires de Louange :
// écran des règles et écran des résultats.
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:projet_flutter/screens/game_settings.dart';
import 'package:projet_flutter/screens/result_screen.dart';
import 'package:projet_flutter/screens/rules_screen.dart';

void main() {
  testWidgets('RulesScreen s\'affiche avec les règles', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: RulesScreen()));
    await tester.pumpAndSettle();

    expect(find.text('Regles du jeu'), findsOneWidget);
    expect(find.textContaining('Comment jouer'), findsOneWidget);
    expect(find.textContaining('ecran suivant') , findsNothing);
  });

  testWidgets('ResultScreen affiche le vainqueur et les scores', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ResultScreen(
          scorePlayerOne: 28,
          scorePlayerTwo: 20,
          settings: GameSettings(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Victoire de Joueur 1'), findsOneWidget);
    expect(find.text('28'), findsOneWidget);
    expect(find.text('20'), findsOneWidget);
    expect(find.text('Nouvelle partie'), findsOneWidget);
  });

  testWidgets('ResultScreen gère l\'égalité', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ResultScreen(
          scorePlayerOne: 24,
          scorePlayerTwo: 24,
          settings: GameSettings(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('Match nul'), findsOneWidget);
  });
}
