import 'dart:math' as math;

import 'package:flutter/painting.dart';
import 'package:gobo/gobo.dart';

class MaterialBoardTheme extends BoardTheme {
  MaterialBoardTheme({
    required List<Color> surfaceColors,
    required this.lineColor,
    Color? starPointColor,
    Color? edgeColor,
    List<Color> grainColors = const [],
    this.grainOpacity = 0.18,
    this.grainCount = 36,
    this.edgeOpacity = 0.22,
    this.frameOpacity = 0.28,
    this.lineOpacity = 0.88,
    BoardAxisLabels? labels = const BoardAxisLabels.none(),
  })  : surfaceColors = List<Color>.unmodifiable(surfaceColors),
        grainColors = List<Color>.unmodifiable(grainColors),
        starPointColor = starPointColor ?? lineColor,
        edgeColor = edgeColor ?? lineColor,
        super(
          paint: Paint()
            ..color = surfaceColors.isEmpty
                ? const Color.fromRGBO(214, 181, 105, 1)
                : surfaceColors.first,
          labels: labels ?? const BoardAxisLabels.none(),
        );

  final List<Color> surfaceColors;
  final List<Color> grainColors;
  final Color lineColor;
  final Color starPointColor;
  final Color edgeColor;
  final double grainOpacity;
  final int grainCount;
  final double edgeOpacity;
  final double frameOpacity;
  final double lineOpacity;

  @override
  void renderBackground(Canvas canvas, BoardComponent board) {
    final rect = Rect.fromLTWH(0, 0, board.size.x, board.size.y);
    final colors =
        surfaceColors.isEmpty ? [paint.color, paint.color] : surfaceColors;

    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors.length == 1 ? [colors.first, colors.first] : colors,
        ).createShader(rect),
    );

    _drawGrain(canvas, rect);

    canvas.drawRect(
      rect,
      Paint()
        ..shader = RadialGradient(
          radius: 0.92,
          colors: [const Color(0x00000000), _alpha(edgeColor, edgeOpacity)],
          stops: const [0.58, 1],
        ).createShader(rect),
    );

    final frameWidth = math.max(rect.width * 0.005, 1.0);
    canvas.drawRect(
      rect.deflate(frameWidth / 2),
      Paint()
        ..color = _alpha(edgeColor, frameOpacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = frameWidth,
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

  void _drawGrain(Canvas canvas, Rect rect) {
    if (grainColors.isEmpty || grainOpacity <= 0 || grainCount <= 0) {
      return;
    }

    canvas.save();
    canvas.clipRect(rect);
    for (var i = 0; i < grainCount; i++) {
      final t = (i + 1) / (grainCount + 1);
      final baseY =
          rect.top + rect.height * t + math.sin(i * 1.73) * rect.height * 0.018;
      final wobble = rect.height * (0.005 + (i % 5) * 0.0012);
      final paint = Paint()
        ..color = _alpha(
          grainColors[i % grainColors.length],
          grainOpacity * (0.38 + (i % 4) * 0.13),
        )
        ..style = PaintingStyle.stroke
        ..strokeWidth = math.max(rect.width * (0.0012 + (i % 3) * 0.00035), 0.5)
        ..strokeCap = StrokeCap.round
        ..isAntiAlias = true;

      final path = Path()..moveTo(rect.left - rect.width * 0.04, baseY);
      for (var step = 1; step <= 10; step++) {
        final x = rect.left + rect.width * step / 10;
        final y = baseY +
            math.sin(step * 0.95 + i * 0.57) * wobble +
            math.cos(step * 1.41 + i * 0.23) * wobble * 0.45;
        path.lineTo(x, y);
      }
      path.lineTo(rect.right + rect.width * 0.04, baseY);
      canvas.drawPath(path, paint);

      if (i % 9 == 4) {
        final knotCenter = Offset(
          rect.left + rect.width * (0.18 + ((i * 37) % 63) / 100),
          baseY + wobble,
        );
        final knotRect = Rect.fromCenter(
          center: knotCenter,
          width: rect.width * (0.08 + (i % 3) * 0.018),
          height: rect.height * 0.018,
        );
        canvas.drawOval(
          knotRect,
          Paint()
            ..color = _alpha(
              grainColors[(i + 1) % grainColors.length],
              grainOpacity * 0.42,
            )
            ..style = PaintingStyle.stroke
            ..strokeWidth = math.max(rect.width * 0.0012, 0.5)
            ..isAntiAlias = true,
        );
      }
    }
    canvas.restore();
  }

  Color _alpha(Color color, double opacity) {
    final normalized = opacity.clamp(0.0, 1.0);
    return color.withAlpha((normalized * 255).round());
  }
}
