import 'package:flutter/material.dart';
import 'package:gobo/gobo.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

class ThemePreviewBoard extends BoardComponent {
  ThemePreviewBoard({
    required this.visualTheme,
    super.width,
    super.height,
  }) : super(
          boardSize: 9,
          theme: visualTheme.board(),
        );

  final GoboVisualTheme visualTheme;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    putStone(visualTheme.blackStone(), const Coordinate(2, 2));
    putStone(visualTheme.whiteStone(), const Coordinate(3, 2));
    putStone(visualTheme.blackStone(), const Coordinate(4, 3));
    putStone(visualTheme.whiteStone(), const Coordinate(5, 3));
    putStone(visualTheme.blackStone(), const Coordinate(3, 5));
    putStone(visualTheme.whiteStone(), const Coordinate(5, 5));
    putStone(visualTheme.blackStone(), const Coordinate(6, 6));
    putStone(visualTheme.whiteStone(), const Coordinate(2, 6));
  }
}

@widgetbook.UseCase(name: 'Visual Catalogue', type: GoboVisualTheme)
Widget buildThemeCatalogueUseCase(BuildContext context) {
  return ColoredBox(
    color: const Color(0xFFF5F3EE),
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Wrap(
        spacing: 20,
        runSpacing: 20,
        children: [
          for (final visualTheme in GoboVisualThemes.all)
            _ThemeTile(visualTheme: visualTheme),
        ],
      ),
    ),
  );
}

class _ThemeTile extends StatelessWidget {
  const _ThemeTile({
    required this.visualTheme,
  });

  final GoboVisualTheme visualTheme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 332,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0x1A000000)),
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Gobo(
                    board: ThemePreviewBoard(
                      visualTheme: visualTheme,
                      width: 300,
                      height: 300,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                visualTheme.name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: const Color(0xFF171717),
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                visualTheme.materials,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF6A6258),
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                visualTheme.description,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF4D4A45),
                      height: 1.35,
                    ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  for (final color in visualTheme.swatches)
                    Expanded(
                      child: Container(
                        height: 8,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
