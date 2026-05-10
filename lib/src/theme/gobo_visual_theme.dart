import 'package:flutter/painting.dart';
import 'package:gobo/gobo.dart';

typedef BoardThemeFactory = BoardTheme Function({BoardAxisLabels? labels});
typedef StoneFactory = StoneComponent Function({double? radius});

class GoboVisualTheme {
  GoboVisualTheme({
    required this.id,
    required this.name,
    required this.materials,
    required this.description,
    required this.boardTheme,
    required this.blackStone,
    required this.whiteStone,
    required this.accentColor,
    required this.swatches,
  });

  final String id;
  final String name;
  final String materials;
  final String description;
  final BoardThemeFactory boardTheme;
  final StoneFactory blackStone;
  final StoneFactory whiteStone;
  final Color accentColor;
  final List<Color> swatches;

  BoardTheme board({BoardAxisLabels? labels}) => boardTheme(labels: labels);
}

abstract final class GoboVisualThemes {
  static final kayaSlateShell = GoboVisualTheme(
    id: 'kaya-slate-shell',
    name: 'Hon Kaya, Slate & Shell',
    materials: 'Photographic kaya board, slate black, clamshell white',
    description:
        'A traditional Japanese set: honey kaya grain, polished slate, and luminous clamshell striations.',
    boardTheme: BoardThemes.photographicKaya,
    blackStone: Stones.slateBlack,
    whiteStone: Stones.shellWhite,
    accentColor: const Color(0xFFEBC36D),
    swatches: const [
      Color(0xFFEBC36D),
      Color(0xFF38200B),
      Color(0xFF08090B),
      Color(0xFFF2EEDC),
    ],
  );

  static final kayaYunzi = GoboVisualTheme(
    id: 'kaya-yunzi',
    name: 'Kaya & Yunzi',
    materials: 'Photographic kaya board, smoky Yunzi stones',
    description:
        'Yunnan-inspired stones with cloudy mineral depth on a calm kaya surface.',
    boardTheme: BoardThemes.photographicKaya,
    blackStone: Stones.yunziBlack,
    whiteStone: Stones.yunziWhite,
    accentColor: const Color(0xFFF3C978),
    swatches: const [
      Color(0xFFF3C978),
      Color(0xFF3E240C),
      Color(0xFF101916),
      Color(0xFFE9DCAA),
    ],
  );

  static final bambooJade = GoboVisualTheme(
    id: 'bamboo-jade',
    name: 'Bamboo & Jade',
    materials: 'Photographic bamboo board, deep and pale jade stones',
    description:
        'A collector set with real bamboo striping and nephrite-like stones, quiet but unmistakable.',
    boardTheme: BoardThemes.photographicBamboo,
    blackStone: Stones.jadeBlack,
    whiteStone: Stones.jadeWhite,
    accentColor: const Color(0xFFB99145),
    swatches: const [
      Color(0xFFB99145),
      Color(0xFF2F2410),
      Color(0xFF11342D),
      Color(0xFFB8D9BF),
    ],
  );

  static final walnutAgate = GoboVisualTheme(
    id: 'walnut-agate',
    name: 'Walnut & Agate',
    materials: 'Photographic walnut board, banded agate stones',
    description:
        'A dramatic salon set: dark oiled walnut and translucent agate bands with mineral warmth.',
    boardTheme: BoardThemes.photographicWalnut,
    blackStone: Stones.agateBlack,
    whiteStone: Stones.agateWhite,
    accentColor: const Color(0xFF8F5B33),
    swatches: const [
      Color(0xFF8F5B33),
      Color(0xFF1D100A),
      Color(0xFF4C2D30),
      Color(0xFFE4B99F),
    ],
  );

  static final washiSlateShell = GoboVisualTheme(
    id: 'washi-slate-shell',
    name: 'Washi Study',
    materials: 'Photographic washi board, slate black, clamshell white',
    description:
        'A spare study surface with handmade-paper fibers and traditional stones for high-contrast review.',
    boardTheme: BoardThemes.photographicWashi,
    blackStone: Stones.slateBlack,
    whiteStone: Stones.shellWhite,
    accentColor: const Color(0xFFCEC4B1),
    swatches: const [
      Color(0xFFEDE8DC),
      Color(0xFF17130F),
      Color(0xFF000000),
      Color(0xFFEFEFEA),
    ],
  );

  static final walnutSlateShell = GoboVisualTheme(
    id: 'walnut-slate-shell',
    name: 'Walnut Tournament',
    materials: 'Photographic walnut board, slate black, clamshell white',
    description:
        'Traditional stones on a darker board for a denser, more contemplative playing surface.',
    boardTheme: BoardThemes.photographicWalnut,
    blackStone: Stones.slateBlack,
    whiteStone: Stones.shellWhite,
    accentColor: const Color(0xFF8F5B33),
    swatches: const [
      Color(0xFF5C341E),
      Color(0xFF150C07),
      Color(0xFF000000),
      Color(0xFFF2EEDC),
    ],
  );

  static final sfRedwood = GoboVisualTheme(
    id: 'sf-redwood',
    name: 'San Francisco Redwood',
    materials: 'California redwood board, slate black, clamshell white',
    description:
        'A Northern California set: redwood grain, coastal restraint, and traditional stones with a fog-softened warmth.',
    boardTheme: BoardThemes.photographicRedwood,
    blackStone: Stones.slateBlack,
    whiteStone: Stones.shellWhite,
    accentColor: const Color(0xFF9C4D24),
    swatches: const [
      Color(0xFF9C4D24),
      Color(0xFF3D160A),
      Color(0xFF0A0C0D),
      Color(0xFFF2EEDC),
    ],
  );

  static final animeDojo = GoboVisualTheme(
    id: 'anime-dojo',
    name: 'Anime Dojo',
    materials: 'Animation-painted kaya board, cinematic cel stones',
    description:
        'A mature anime prop-painting treatment: warm dojo light, hand-painted wood, and restrained cel-polished stones.',
    boardTheme: BoardThemes.animeKaya,
    blackStone: Stones.animeBlack,
    whiteStone: Stones.animeWhite,
    accentColor: const Color(0xFFE5A13C),
    swatches: const [
      Color(0xFFE5A13C),
      Color(0xFF35200C),
      Color(0xFF111922),
      Color(0xFFF5E6CA),
    ],
  );

  static final all = [
    kayaSlateShell,
    kayaYunzi,
    bambooJade,
    walnutAgate,
    washiSlateShell,
    walnutSlateShell,
    sfRedwood,
    animeDojo,
  ];
}
