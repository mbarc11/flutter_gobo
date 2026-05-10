import 'package:flutter/material.dart';
import 'const.dart';

abstract final class StonePainters {
  static Rect get _stoneRect => Rect.fromCircle(
        center: const Offset(referenceStoneRadius, referenceStoneRadius),
        radius: referenceStoneRadius,
      );

  static Color _alpha(Color color, double opacity) {
    final normalized = opacity.clamp(0.0, 1.0);
    return color.withAlpha((normalized * 255).round());
  }

  static Paint invisible() => Paint()..color = const Color(0x00000000);

  static Paint black() => Paint()..color = Colors.black;

  static List<Paint> white() => [
        Paint()
          ..color = const Color(0xffffffff)
          ..style = PaintingStyle.fill,
        Paint()
          ..color = const Color(0xff000000)
          ..style = PaintingStyle.stroke
          ..strokeWidth = referenceStoneRadius * 0.08,
      ];

  // TODO: this is not the same as the wikipedia stones
  // but I have no time to fix it now
  static Paint wikipediaBlack() => Paint()
    ..shader = const RadialGradient(
      colors: [Color(0xFF777777), Color(0xFF222222), Color(0xFF000000)],
      stops: [0, 0.3, 1],
      radius: 0.8,
      center: Alignment(0.6, 0.6),
    ).createShader(
      Rect.fromCircle(
        center: const Offset(0, 0),
        radius: referenceStoneRadius,
      ),
    );

  // TODO: this is not the same as the wikipedia stones
  // but I have no time to fix it now
  static Paint wikipediaWhite() => Paint()
    ..shader = const RadialGradient(
      colors: [Color(0xffffffff), Color(0xffdddddd), Color(0xff777777)],
      stops: [0.7, 0.9, 1],
      radius: 0.48,
      center: Alignment(0.97, 0.99),
    ).createShader(
      Rect.fromCircle(
        center: const Offset(0, 0),
        radius: referenceStoneRadius,
      ),
    );

  static List<Paint> slateBlack() => [
        _radial(
          colors: const [
            Color(0xFF5B5C61),
            Color(0xFF27282D),
            Color(0xFF08090B)
          ],
          stops: const [0, 0.44, 1],
          center: const Alignment(-0.42, -0.48),
          radius: 1.18,
        ),
        _linear(
          colors: [
            _alpha(Colors.white, 0.16),
            Colors.transparent,
            _alpha(const Color(0xFF000000), 0.24),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        _rim(const Color(0xFF010101), opacity: 0.78, strokeWidth: 0.055),
        _highlight(opacity: 0.18, radius: 0.5),
      ];

  static List<Paint> shellWhite() => [
        _radial(
          colors: const [
            Color(0xFFFFFFFF),
            Color(0xFFF2EEDC),
            Color(0xFFC8BFA8)
          ],
          stops: const [0, 0.72, 1],
          center: const Alignment(-0.48, -0.56),
          radius: 1.1,
        ),
        _sweep(
          colors: [
            _alpha(const Color(0xFFFFFFFF), 0.32),
            _alpha(const Color(0xFFE8D9B7), 0.16),
            _alpha(const Color(0xFFBFD4DA), 0.2),
            Colors.transparent,
            _alpha(const Color(0xFFFFFFFF), 0.32),
          ],
        ),
        _linear(
          colors: [
            _alpha(const Color(0xFFFFFFFF), 0.28),
            Colors.transparent,
            _alpha(const Color(0xFF857861), 0.2),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        _rim(const Color(0xFF756D60), opacity: 0.42, strokeWidth: 0.04),
      ];

  static List<Paint> yunziBlack() => [
        _radial(
          colors: const [
            Color(0xFF26332F),
            Color(0xFF101916),
            Color(0xFF020403)
          ],
          stops: const [0, 0.58, 1],
          center: const Alignment(-0.36, -0.5),
          radius: 1.24,
        ),
        _radial(
          colors: [_alpha(const Color(0xFF8E9A72), 0.18), Colors.transparent],
          stops: const [0, 0.66],
          center: const Alignment(-0.3, -0.34),
          radius: 0.82,
        ),
        _rim(const Color(0xFF020302), opacity: 0.84, strokeWidth: 0.05),
        _highlight(opacity: 0.12, radius: 0.42),
      ];

  static List<Paint> yunziWhite() => [
        _radial(
          colors: const [
            Color(0xFFFDF7E3),
            Color(0xFFE9DCAA),
            Color(0xFFB7A16D)
          ],
          stops: const [0, 0.66, 1],
          center: const Alignment(-0.46, -0.48),
          radius: 1.18,
        ),
        _radial(
          colors: [_alpha(const Color(0xFFFFF7C8), 0.34), Colors.transparent],
          stops: const [0, 0.6],
          center: const Alignment(-0.15, -0.2),
          radius: 0.92,
        ),
        _rim(const Color(0xFF8F7D4C), opacity: 0.5, strokeWidth: 0.04),
      ];

  static List<Paint> agateBlack() => [
        _radial(
          colors: const [
            Color(0xFF4C2D30),
            Color(0xFF1D1216),
            Color(0xFF060305)
          ],
          stops: const [0, 0.5, 1],
          center: const Alignment(-0.45, -0.45),
          radius: 1.22,
        ),
        _sweep(
          colors: [
            _alpha(const Color(0xFFFFB17A), 0.16),
            Colors.transparent,
            _alpha(const Color(0xFF7B3A55), 0.26),
            Colors.transparent,
            _alpha(const Color(0xFFFFD7A1), 0.12),
            _alpha(const Color(0xFFFFB17A), 0.16),
          ],
        ),
        _rim(const Color(0xFF090405), opacity: 0.82, strokeWidth: 0.055),
        _highlight(opacity: 0.14, radius: 0.44),
      ];

  static List<Paint> agateWhite() => [
        _radial(
          colors: const [
            Color(0xFFFFF4E8),
            Color(0xFFE4B99F),
            Color(0xFF9F6D69)
          ],
          stops: const [0, 0.7, 1],
          center: const Alignment(-0.45, -0.5),
          radius: 1.14,
        ),
        _sweep(
          colors: [
            _alpha(const Color(0xFFFFFFFF), 0.28),
            _alpha(const Color(0xFFC27874), 0.2),
            Colors.transparent,
            _alpha(const Color(0xFFFFD5B9), 0.2),
            _alpha(const Color(0xFFFFFFFF), 0.28),
          ],
        ),
        _rim(const Color(0xFF805756), opacity: 0.48, strokeWidth: 0.04),
      ];

  static List<Paint> jadeBlack() => [
        _radial(
          colors: const [
            Color(0xFF245247),
            Color(0xFF11342D),
            Color(0xFF031411)
          ],
          stops: const [0, 0.56, 1],
          center: const Alignment(-0.42, -0.48),
          radius: 1.18,
        ),
        _linear(
          colors: [
            _alpha(const Color(0xFFBDE6CF), 0.18),
            Colors.transparent,
            _alpha(const Color(0xFF001F19), 0.28),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        _rim(const Color(0xFF00110E), opacity: 0.78, strokeWidth: 0.052),
        _highlight(opacity: 0.14, radius: 0.46),
      ];

  static List<Paint> jadeWhite() => [
        _radial(
          colors: const [
            Color(0xFFEFFFF0),
            Color(0xFFB8D9BF),
            Color(0xFF6F9878)
          ],
          stops: const [0, 0.67, 1],
          center: const Alignment(-0.44, -0.5),
          radius: 1.12,
        ),
        _linear(
          colors: [
            _alpha(const Color(0xFFFFFFFF), 0.32),
            Colors.transparent,
            _alpha(const Color(0xFF456B4E), 0.18),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        _rim(const Color(0xFF4E7357), opacity: 0.46, strokeWidth: 0.04),
      ];

  static List<Paint> inkBlack() => [
        _radial(
          colors: const [
            Color(0xFF3B3B3B),
            Color(0xFF111111),
            Color(0xFF000000)
          ],
          stops: const [0, 0.5, 1],
          center: const Alignment(-0.38, -0.45),
          radius: 1.16,
        ),
        _rim(const Color(0xFF000000), opacity: 0.9, strokeWidth: 0.058),
        _highlight(opacity: 0.1, radius: 0.38),
      ];

  static List<Paint> porcelainWhite() => [
        _radial(
          colors: const [
            Color(0xFFFFFFFF),
            Color(0xFFEFEFEA),
            Color(0xFFB9B9B1)
          ],
          stops: const [0, 0.75, 1],
          center: const Alignment(-0.48, -0.54),
          radius: 1.08,
        ),
        _radial(
          colors: [_alpha(const Color(0xFFB8D8FF), 0.16), Colors.transparent],
          stops: const [0, 0.62],
          center: const Alignment(-0.14, -0.2),
          radius: 0.9,
        ),
        _rim(const Color(0xFF8B8B84), opacity: 0.42, strokeWidth: 0.04),
      ];

  static List<Paint> animeBlack() => [
        _radial(
          colors: const [
            Color(0xFF3C2B55),
            Color(0xFF141322),
            Color(0xFF05050B)
          ],
          stops: const [0, 0.5, 1],
          center: const Alignment(-0.5, -0.55),
          radius: 1.12,
        ),
        _radial(
          colors: [_alpha(const Color(0xFFFF7AA8), 0.22), Colors.transparent],
          stops: const [0, 0.48],
          center: const Alignment(-0.58, -0.58),
          radius: 0.5,
        ),
        _rim(const Color(0xFF040409), opacity: 0.9, strokeWidth: 0.065),
      ];

  static List<Paint> animeWhite() => [
        _radial(
          colors: const [
            Color(0xFFFFFFFF),
            Color(0xFFE7F7FF),
            Color(0xFF75B9D7)
          ],
          stops: const [0, 0.72, 1],
          center: const Alignment(-0.55, -0.58),
          radius: 1.06,
        ),
        _radial(
          colors: [_alpha(const Color(0xFFFFF3A6), 0.34), Colors.transparent],
          stops: const [0, 0.45],
          center: const Alignment(-0.42, -0.48),
          radius: 0.48,
        ),
        _rim(const Color(0xFF356B80), opacity: 0.46, strokeWidth: 0.045),
      ];

  static List<Paint> glassBlack() => [
        _radial(
          colors: const [
            Color(0xFF52606D),
            Color(0xFF171B21),
            Color(0xFF030406)
          ],
          stops: const [0, 0.48, 1],
          center: const Alignment(-0.5, -0.52),
          radius: 1.18,
        ),
        _linear(
          colors: [
            _alpha(const Color(0xFFFFFFFF), 0.22),
            Colors.transparent,
            _alpha(const Color(0xFF000000), 0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        _rim(const Color(0xFF000000), opacity: 0.86, strokeWidth: 0.055),
        _highlight(opacity: 0.22, radius: 0.34),
      ];

  static List<Paint> moonstoneWhite() => [
        _radial(
          colors: const [
            Color(0xFFFFFFFF),
            Color(0xFFDDE5EA),
            Color(0xFF94A4B0)
          ],
          stops: const [0, 0.7, 1],
          center: const Alignment(-0.45, -0.48),
          radius: 1.12,
        ),
        _sweep(
          colors: [
            _alpha(const Color(0xFFBFEAFF), 0.28),
            Colors.transparent,
            _alpha(const Color(0xFFFFF1B7), 0.18),
            Colors.transparent,
            _alpha(const Color(0xFFBFEAFF), 0.28),
          ],
        ),
        _rim(const Color(0xFF697986), opacity: 0.5, strokeWidth: 0.04),
      ];

  static Paint _radial({
    required List<Color> colors,
    required Alignment center,
    List<double>? stops,
    double radius = 1,
  }) =>
      Paint()
        ..shader = RadialGradient(
          colors: colors,
          stops: stops,
          center: center,
          radius: radius,
        ).createShader(_stoneRect);

  static Paint _linear({
    required List<Color> colors,
    required Alignment begin,
    required Alignment end,
    List<double>? stops,
  }) =>
      Paint()
        ..shader = LinearGradient(
          colors: colors,
          stops: stops,
          begin: begin,
          end: end,
        ).createShader(_stoneRect);

  static Paint _sweep({required List<Color> colors, List<double>? stops}) =>
      Paint()
        ..shader = SweepGradient(
          colors: colors,
          stops: stops,
          center: Alignment.center,
        ).createShader(_stoneRect);

  static Paint _rim(
    Color color, {
    required double opacity,
    required double strokeWidth,
  }) =>
      Paint()
        ..color = _alpha(color, opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = referenceStoneRadius * strokeWidth
        ..isAntiAlias = true;

  static Paint _highlight({required double opacity, required double radius}) =>
      _radial(
        colors: [_alpha(Colors.white, opacity), Colors.transparent],
        stops: const [0, 1],
        center: const Alignment(-0.55, -0.6),
        radius: radius,
      );
}
