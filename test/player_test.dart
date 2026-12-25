import 'package:flutter_test/flutter_test.dart';
import 'package:projet_flutter/engine/player.dart';

void main() {
  test('Sud possède les trous 0 à 5', () {
    final sud = Player(side: PlayerSide.sud, name: 'Joueur 1');
    expect(sud.ownsHole(0), isTrue);
    expect(sud.ownsHole(5), isTrue);
    expect(sud.ownsHole(6), isFalse);
    expect(sud.capturedSeeds, 0);
  });

  test('Nord possède les trous 6 à 11', () {
    final nord = Player(side: PlayerSide.nord, name: 'Joueur 2');
    expect(nord.ownsHole(4), isFalse);
    expect(nord.ownsHole(6), isTrue);
    expect(nord.ownsHole(11), isTrue);
  });
}
