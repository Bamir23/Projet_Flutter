
import 'package:flutter_test/flutter_test.dart';
import 'package:projet_flutter/main.dart';

void main() {
  testWidgets('Affichage du plateau Awale', (WidgetTester tester) async {
    await tester.pumpWidget(const AwaleApp());

    // Vérifier le titre
    expect(find.text('AWALÉ'), findsOneWidget);

    // Vérifier les deux joueurs
    expect(find.text('J1'), findsOneWidget);
    expect(find.text('J2'), findsOneWidget);

    // Vérifier les deux scores
    expect(find.text('0'), findsNWidgets(2));

    // Vérifier les douze cases contenant quatre graines
    expect(find.text('4'), findsNWidgets(12));
  });
}
