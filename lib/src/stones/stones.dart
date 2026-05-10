export 'stone_component.dart';
export 'asset_stone_component.dart';

import 'asset_stone_component.dart';
import './stone_component.dart';
import 'stone_painters.dart';

abstract final class Stones {
  /// A stone that is invisible.
  static var invisible = ({double? radius}) =>
      StoneComponent(paintLayers: [StonePainters.invisible()], radius: radius);

  /// A simple black stone.
  static var black = ({double? radius}) =>
      StoneComponent(paintLayers: [StonePainters.black()], radius: radius);

  /// A simple white stone.
  static var white = ({double? radius}) =>
      StoneComponent(paintLayers: StonePainters.white(), radius: radius);

  /// A stone used in Wikipedia.
  static var wikipediaBlack = ({double? radius}) => StoneComponent(
        paintLayers: [StonePainters.wikipediaBlack()],
        radius: radius,
      );

  /// A stone used in Wikipedia.
  static var wikipediaWhite = ({double? radius}) => StoneComponent(
        paintLayers: [StonePainters.wikipediaWhite()],
        radius: radius,
      );

  /// A dark stone inspired by polished slate.
  static var slateBlack = ({double? radius}) => AssetStoneComponent(
        assetPath: 'assets/gobo/stones/slate_black.png',
        radius: radius,
      );

  /// A white stone inspired by polished clamshell.
  static var shellWhite = ({double? radius}) => AssetStoneComponent(
        assetPath: 'assets/gobo/stones/shell_white.png',
        radius: radius,
        shadowOpacity: 0.22,
      );

  /// A smoky black Yunzi-style stone.
  static var yunziBlack = ({double? radius}) => AssetStoneComponent(
        assetPath: 'assets/gobo/stones/yunzi_black.png',
        radius: radius,
      );

  /// A warm white Yunzi-style stone.
  static var yunziWhite = ({double? radius}) => AssetStoneComponent(
        assetPath: 'assets/gobo/stones/yunzi_white.png',
        radius: radius,
        shadowOpacity: 0.22,
      );

  /// A dark banded agate stone.
  static var agateBlack = ({double? radius}) => AssetStoneComponent(
        assetPath: 'assets/gobo/stones/agate_black.png',
        radius: radius,
      );

  /// A light banded agate stone.
  static var agateWhite = ({double? radius}) => AssetStoneComponent(
        assetPath: 'assets/gobo/stones/agate_white.png',
        radius: radius,
        shadowOpacity: 0.22,
      );

  /// A deep green jade stone.
  static var jadeBlack = ({double? radius}) => AssetStoneComponent(
        assetPath: 'assets/gobo/stones/jade_black.png',
        radius: radius,
      );

  /// A pale jade stone.
  static var jadeWhite = ({double? radius}) => AssetStoneComponent(
        assetPath: 'assets/gobo/stones/jade_white.png',
        radius: radius,
        shadowOpacity: 0.22,
      );

  /// A brushy ink stone for minimal black-and-white themes.
  static var inkBlack = ({double? radius}) =>
      StoneComponent(paintLayers: StonePainters.inkBlack(), radius: radius);

  /// A porcelain white stone for minimal black-and-white themes.
  static var porcelainWhite = ({double? radius}) => StoneComponent(
        paintLayers: StonePainters.porcelainWhite(),
        radius: radius,
      );

  /// A stylized cel-shaded black stone.
  static var animeBlack = ({double? radius}) => AssetStoneComponent(
        assetPath: 'assets/gobo/stones/anime_black.png',
        radius: radius,
      );

  /// A stylized cel-shaded white stone.
  static var animeWhite = ({double? radius}) => AssetStoneComponent(
        assetPath: 'assets/gobo/stones/anime_white.png',
        radius: radius,
        shadowOpacity: 0.22,
      );

  /// A glossy black glass stone.
  static var glassBlack = ({double? radius}) =>
      StoneComponent(paintLayers: StonePainters.glassBlack(), radius: radius);

  /// A pearlescent moonstone white stone.
  static var moonstoneWhite = ({double? radius}) => StoneComponent(
        paintLayers: StonePainters.moonstoneWhite(),
        radius: radius,
      );
}
