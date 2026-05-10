import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';
import 'package:gobo/gobo.dart';

class AssetBoardTheme extends BoardTheme {
  AssetBoardTheme({
    required this.assetPath,
    this.package = 'gobo',
    required this.lineColor,
    Color? starPointColor,
    Color? edgeColor,
    Color fallbackColor = const Color.fromRGBO(214, 181, 105, 1),
    this.lineOpacity = 0.82,
    this.edgeOpacity = 0.18,
    BoardAxisLabels? labels = const BoardAxisLabels.none(),
  })  : starPointColor = starPointColor ?? lineColor,
        edgeColor = edgeColor ?? lineColor,
        super(
          paint: Paint()..color = fallbackColor,
          labels: labels ?? const BoardAxisLabels.none(),
        );

  final String assetPath;
  final String? package;
  final Color lineColor;
  final Color starPointColor;
  final Color edgeColor;
  final double lineOpacity;
  final double edgeOpacity;

  ui.Image? _image;

  static final Map<String, ui.Image> _imageCache = {};

  @override
  Future<void> onLoad() async {
    final key = package == null ? assetPath : 'packages/$package/$assetPath';
    _image = _imageCache[key];
    if (_image != null) {
      return;
    }

    final data = await rootBundle.load(key);
    final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    final frame = await codec.getNextFrame();
    _image = frame.image;
    _imageCache[key] = _image!;
  }

  @override
  void renderBackground(Canvas canvas, BoardComponent board) {
    final rect = Rect.fromLTWH(0, 0, board.size.x, board.size.y);
    final image = _image;
    if (image == null) {
      super.renderBackground(canvas, board);
    } else {
      canvas.drawImageRect(
        image,
        Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
        rect,
        Paint()
          ..filterQuality = FilterQuality.high
          ..isAntiAlias = true,
      );
    }

    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          radius: 0.92,
          colors: [
            const Color(0x00000000),
            _alpha(edgeColor, edgeOpacity),
          ],
          stops: const [0.62, 1],
        ).createShader(rect),
    );
  }

  @override
  Paint linePaint(BoardComponent board, {int? x, int? y}) {
    return Paint()
      ..color = _alpha(lineColor, lineOpacity)
      ..strokeWidth = lineThickness(board, x: x, y: y)
      ..strokeCap = StrokeCap.square
      ..isAntiAlias = true;
  }

  @override
  Paint starPointPaint(BoardComponent board) {
    return Paint()
      ..color = _alpha(starPointColor, lineOpacity)
      ..isAntiAlias = true;
  }

  Color _alpha(Color color, double opacity) {
    final normalized = opacity.clamp(0.0, 1.0);
    return color.withAlpha((normalized * 255).round());
  }
}
