// =============================================================
// graph_painter.dart
// 一筆書きの図形の描画担当（CustomPainter）。
//   ・辺（未使用＝灰色、通過済み＝青）
//   ・ノード（点。現在地は強調）
// ノード位置は 0〜1 の割合。画面サイズへ拡大して描きます。
// =============================================================

import 'package:flutter/material.dart';

import 'logic.dart';
import 'models.dart';

class GraphPainter extends CustomPainter {
  final Puzzle puzzle;
  final Set<String> used; // 通過済みの辺
  final int? current; // 現在地のノード

  GraphPainter({required this.puzzle, required this.used, this.current});

  Offset _pos(Node n, Size size) => Offset(n.x * size.width, n.y * size.height);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = Colors.white);

    // 辺
    for (final e in puzzle.edges) {
      final used = this.used.contains(edgeKey(e[0], e[1]));
      final paint = Paint()
        ..color = used ? Colors.blue : Colors.grey.shade400
        ..strokeWidth = used ? 6 : 3
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(
          _pos(puzzle.nodes[e[0]], size), _pos(puzzle.nodes[e[1]], size), paint);
    }

    // ノード
    for (int i = 0; i < puzzle.nodes.length; i++) {
      final isCurrent = i == current;
      final p = _pos(puzzle.nodes[i], size);
      canvas.drawCircle(p, isCurrent ? 14 : 10,
          Paint()..color = isCurrent ? Colors.amber : Colors.indigo);
      canvas.drawCircle(
          p,
          isCurrent ? 14 : 10,
          Paint()
            ..color = Colors.black
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2);
    }
  }

  @override
  bool shouldRepaint(covariant GraphPainter oldDelegate) => true;
}
