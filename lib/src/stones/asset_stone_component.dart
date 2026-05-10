import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';

import 'const.dart';
import 'stone_component.dart';
import 'stone_painters.dart';

class AssetStoneComponent extends StoneComponent {
  AssetStoneComponent({
    required this.assetPath,
    this.package = 'gobo',
    super.radius,
    this.shadowOpacity = 0.28,
  }) : super(
          paintLayers: [StonePainters.invisible()],
        );

  final String assetPath;
  final String? package;
  final double shadowOpacity;

  ui.Image? _image;
  double _opacity = 1;

  static final Map<String, ui.Image> _imageCache = {};

  @override
  Future<void> onLoad() async {
    await super.onLoad();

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
  set opacity(double value) {
    _opacity = value.clamp(0.0, 1.0);
  }

  @override
  void render(Canvas canvas) {
    final image = _image;
    const rect = Rect.fromLTWH(
      0,
      0,
      referenceStoneRadius * 2,
      referenceStoneRadius * 2,
    );

    if (image == null) {
      super.render(canvas);
      return;
    }

    canvas.drawOval(
      rect.deflate(referenceStoneRadius * 0.04).translate(
            0,
            referenceStoneRadius * 0.045,
          ),
      Paint()
        ..color = Color.fromRGBO(0, 0, 0, shadowOpacity * _opacity)
        ..maskFilter = const MaskFilter.blur(
          BlurStyle.normal,
          referenceStoneRadius * 0.035,
        ),
    );

    canvas.save();
    canvas.clipPath(Path()..addOval(rect));
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      rect,
      Paint()
        ..filterQuality = FilterQuality.high
        ..isAntiAlias = true
        ..colorFilter = ColorFilter.mode(
          Color.fromRGBO(255, 255, 255, _opacity),
          BlendMode.modulate,
        ),
    );
    canvas.restore();
  }
}
