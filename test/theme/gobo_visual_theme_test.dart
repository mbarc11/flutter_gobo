import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gobo/gobo.dart';

void main() {
  test('visual theme catalogue creates boards and stones', () {
    final ids = <String>{};

    for (final visualTheme in GoboVisualThemes.all) {
      expect(ids.add(visualTheme.id), isTrue);
      expect(visualTheme.name, isNotEmpty);
      expect(visualTheme.board(), isA<BoardTheme>());
      expect(visualTheme.blackStone().paintLayers, isNotEmpty);
      expect(visualTheme.whiteStone().paintLayers, isNotEmpty);
      expect(visualTheme.swatches, hasLength(4));
    }
  });

  testWidgets('visual theme catalogue bundles image assets', (tester) async {
    const assetPaths = [
      'assets/gobo/boards/kaya.png',
      'assets/gobo/boards/bamboo.png',
      'assets/gobo/boards/walnut.png',
      'assets/gobo/boards/washi.png',
      'assets/gobo/boards/redwood.png',
      'assets/gobo/boards/anime_kaya.png',
      'assets/gobo/stones/slate_black.png',
      'assets/gobo/stones/shell_white.png',
      'assets/gobo/stones/yunzi_black.png',
      'assets/gobo/stones/yunzi_white.png',
      'assets/gobo/stones/jade_black.png',
      'assets/gobo/stones/jade_white.png',
      'assets/gobo/stones/agate_black.png',
      'assets/gobo/stones/agate_white.png',
      'assets/gobo/stones/anime_black.png',
      'assets/gobo/stones/anime_white.png',
    ];

    for (final assetPath in assetPaths) {
      final bytes = await rootBundle.load('packages/gobo/$assetPath');
      expect(bytes.lengthInBytes, greaterThan(0));
    }
  });
}
