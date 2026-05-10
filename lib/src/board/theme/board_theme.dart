import 'package:flutter/painting.dart';
import 'package:gobo/gobo.dart';

class BoardTheme {
  final Paint paint;
  final BoardAxisLabels labels;

  void renderBackground(Canvas canvas, BoardComponent board) {
    canvas.drawRect(Rect.fromLTWH(0, 0, board.size.x, board.size.y), paint);
  }

  void renderForeground(Canvas canvas, BoardComponent board) {}

  Future<void> onLoad() async {}

  double lineThickness(BoardComponent board, {int? x, int? y}) {
    return board.width * 0.3 / 140 * 19 / board.boardSize;
  }

  Paint linePaint(BoardComponent board, {int? x, int? y}) {
    return Paint()
      ..color = const Color.fromRGBO(0, 0, 0, 1)
      ..strokeWidth = lineThickness(board, x: x, y: y)
      ..strokeCap = StrokeCap.square;
  }

  Paint starPointPaint(BoardComponent board) {
    return Paint()..color = const Color.fromRGBO(0, 0, 0, 1);
  }

  double startPointRadius(BoardComponent board) {
    return board.width * 0.6 / 140 * 19 / board.boardSize;
  }

  double intersectionWidth(BoardComponent board) {
    return board.width / board.boardSize;
  }

  double intersectionHeight(BoardComponent board) {
    return board.width / board.boardSize;
  }

  double stoneRadius(BoardComponent board) {
    return board.width * 3.75 / 140 * 0.95 * 19 / board.boardSize;
  }

  bool isStarPoint(BoardComponent board, int x, int y) {
    List<int> lineIndices = board.boardSize >= 13
        ? [3, board.boardSize - 4]
        : [2, board.boardSize - 3];
    if (board.boardSize % 2 == 1) {
      lineIndices.add((board.boardSize / 2).floor());
    }
    if (lineIndices.contains(x) && lineIndices.contains(y)) {
      return true;
    }
    return false;
  }

  BoardTheme({required this.paint, this.labels = const BoardAxisLabels.none()});
}
