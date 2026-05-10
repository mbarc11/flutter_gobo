import 'package:gobo/gobo.dart';
import 'package:flutter/painting.dart';

abstract class BoardThemes {
  static var basic =
      ({BoardAxisLabels? labels = const BoardAxisLabels.none()}) => BoardTheme(
            paint: Paint()..color = const Color.fromRGBO(214, 181, 105, 1),
            labels: labels ?? const BoardAxisLabels.none(),
          );

  static var book = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      BoardBookTheme(labels: labels ?? const BoardAxisLabels.none());

  static var photographicKaya = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      AssetBoardTheme(
        assetPath: 'assets/gobo/boards/kaya.png',
        fallbackColor: const Color(0xFFDFA856),
        lineColor: const Color(0xFF241204),
        edgeColor: const Color(0xFF6E3B0C),
        lineOpacity: 0.74,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var photographicBamboo = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      AssetBoardTheme(
        assetPath: 'assets/gobo/boards/bamboo.png',
        fallbackColor: const Color(0xFFC6A34F),
        lineColor: const Color(0xFF2E230E),
        edgeColor: const Color(0xFF5C4517),
        lineOpacity: 0.76,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var photographicWalnut = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      AssetBoardTheme(
        assetPath: 'assets/gobo/boards/walnut.png',
        fallbackColor: const Color(0xFF5C341E),
        lineColor: const Color(0xFF150C07),
        starPointColor: const Color(0xFF090503),
        edgeColor: const Color(0xFF120905),
        lineOpacity: 0.7,
        edgeOpacity: 0.28,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var photographicRedwood = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      AssetBoardTheme(
        assetPath: 'assets/gobo/boards/redwood.png',
        fallbackColor: const Color(0xFF9C4D24),
        lineColor: const Color(0xFF1D0E07),
        starPointColor: const Color(0xFF100704),
        edgeColor: const Color(0xFF3D160A),
        lineOpacity: 0.72,
        edgeOpacity: 0.22,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var photographicWashi = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      AssetBoardTheme(
        assetPath: 'assets/gobo/boards/washi.png',
        fallbackColor: const Color(0xFFE8E1D2),
        lineColor: const Color(0xFF181512),
        edgeColor: const Color(0xFF645B4D),
        lineOpacity: 0.82,
        edgeOpacity: 0.12,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var animeKaya = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      AssetBoardTheme(
        assetPath: 'assets/gobo/boards/anime_kaya.png',
        fallbackColor: const Color(0xFFE5A13C),
        lineColor: const Color(0xFF35200C),
        starPointColor: const Color(0xFF241306),
        edgeColor: const Color(0xFF6A3A12),
        lineOpacity: 0.74,
        edgeOpacity: 0.18,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var kaya = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      MaterialBoardTheme(
        surfaceColors: const [
          Color(0xFFEBC36D),
          Color(0xFFDFA856),
          Color(0xFFF3D184),
          Color(0xFFD89B45),
        ],
        grainColors: const [
          Color(0xFF8F5A24),
          Color(0xFFF7DA9A),
          Color(0xFFB9772D),
        ],
        lineColor: const Color(0xFF38200B),
        starPointColor: const Color(0xFF261306),
        edgeColor: const Color(0xFF5D3512),
        grainOpacity: 0.22,
        grainCount: 44,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var shinKaya = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      MaterialBoardTheme(
        surfaceColors: const [
          Color(0xFFF3C978),
          Color(0xFFE7B45D),
          Color(0xFFFFD98D),
          Color(0xFFD69A45),
        ],
        grainColors: const [
          Color(0xFFA26121),
          Color(0xFFF9D99A),
          Color(0xFFBF7830),
        ],
        lineColor: const Color(0xFF3E240C),
        edgeColor: const Color(0xFF6F3E13),
        grainOpacity: 0.2,
        grainCount: 40,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var bamboo = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      MaterialBoardTheme(
        surfaceColors: const [
          Color(0xFFD9BC72),
          Color(0xFFB99145),
          Color(0xFFE8D28C),
          Color(0xFFC69E52),
        ],
        grainColors: const [
          Color(0xFF6E5A25),
          Color(0xFFE8D590),
          Color(0xFF8E7134),
        ],
        lineColor: const Color(0xFF2F2410),
        edgeColor: const Color(0xFF4D3916),
        grainOpacity: 0.2,
        grainCount: 38,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var walnut = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      MaterialBoardTheme(
        surfaceColors: const [
          Color(0xFF8F5B33),
          Color(0xFF5C341E),
          Color(0xFFA56B3A),
          Color(0xFF472719),
        ],
        grainColors: const [
          Color(0xFF2C170E),
          Color(0xFFC8925E),
          Color(0xFF704322),
        ],
        lineColor: const Color(0xFF1D100A),
        starPointColor: const Color(0xFF120906),
        edgeColor: const Color(0xFF1E1009),
        grainOpacity: 0.26,
        grainCount: 42,
        lineOpacity: 0.78,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var ricePaper = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      MaterialBoardTheme(
        surfaceColors: const [
          Color(0xFFF4F1E8),
          Color(0xFFE2D9C8),
          Color(0xFFFFFCF3),
          Color(0xFFD7CCB9),
        ],
        grainColors: const [
          Color(0xFF8C8273),
          Color(0xFFFFFFFF),
          Color(0xFFC2B7A5),
        ],
        lineColor: const Color(0xFF151515),
        edgeColor: const Color(0xFF4C463E),
        grainOpacity: 0.14,
        grainCount: 34,
        edgeOpacity: 0.16,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var monochrome = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      MaterialBoardTheme(
        surfaceColors: const [
          Color(0xFFF8F8F8),
          Color(0xFFE3E3E3),
          Color(0xFFFFFFFF),
          Color(0xFFCFCFCF),
        ],
        grainColors: const [
          Color(0xFF8E8E8E),
          Color(0xFFFFFFFF),
          Color(0xFFB8B8B8),
        ],
        lineColor: const Color(0xFF080808),
        edgeColor: const Color(0xFF1F1F1F),
        grainOpacity: 0.1,
        grainCount: 26,
        edgeOpacity: 0.12,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var inkWash = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      MaterialBoardTheme(
        surfaceColors: const [
          Color(0xFFEDE8DC),
          Color(0xFFCEC4B1),
          Color(0xFFF8F5EA),
          Color(0xFFB9AD98),
        ],
        grainColors: const [
          Color(0xFF5A5147),
          Color(0xFFFFFFFF),
          Color(0xFF9A907F),
        ],
        lineColor: const Color(0xFF17130F),
        edgeColor: const Color(0xFF2B251E),
        grainOpacity: 0.18,
        grainCount: 32,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var animeDawn = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      MaterialBoardTheme(
        surfaceColors: const [
          Color(0xFFFFC56F),
          Color(0xFFFF9B78),
          Color(0xFFF7E08F),
          Color(0xFF6FD0D4),
        ],
        grainColors: const [
          Color(0xFFFFF0B8),
          Color(0xFFD96B5D),
          Color(0xFF318D91),
        ],
        lineColor: const Color(0xFF3A2135),
        starPointColor: const Color(0xFF271125),
        edgeColor: const Color(0xFF5B2A38),
        grainOpacity: 0.16,
        grainCount: 24,
        edgeOpacity: 0.18,
        labels: labels ?? const BoardAxisLabels.none(),
      );

  static var midnight = (
          {BoardAxisLabels? labels = const BoardAxisLabels.none()}) =>
      MaterialBoardTheme(
        surfaceColors: const [
          Color(0xFF151820),
          Color(0xFF2B2D35),
          Color(0xFF0E1016),
          Color(0xFF3A322B),
        ],
        grainColors: const [
          Color(0xFF77808A),
          Color(0xFF090A0E),
          Color(0xFFB59E72),
        ],
        lineColor: const Color(0xFFD9C58F),
        starPointColor: const Color(0xFFF3E0A8),
        edgeColor: const Color(0xFF05060A),
        grainOpacity: 0.14,
        grainCount: 30,
        edgeOpacity: 0.36,
        lineOpacity: 0.76,
        labels: labels ?? const BoardAxisLabels.none(),
      );
}
