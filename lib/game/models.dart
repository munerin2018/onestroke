// =============================================================
// models.dart
// 一筆書きゲームのデータ定義とパズル。
//   ・経路判定・クリア判定は logic.dart
//   ・画面・描画は game_screen.dart / graph_painter.dart
// に分けています。
// =============================================================

// ノード（点）の位置。x,y は 0〜1 の割合（描画時に画面サイズへ拡大）。
class Node {
  final double x;
  final double y;
  const Node(this.x, this.y);
}

// パズル（点の配置と、結ぶべき辺の一覧）。
//   edges は [a, b]（ノード番号のペア）。無向辺。
class Puzzle {
  final String name;
  final List<Node> nodes;
  final List<List<int>> edges;
  const Puzzle(this.name, this.nodes, this.edges);
}

// 収録パズル（いずれも一筆書きできる＝オイラー路を持つ）。
const List<Puzzle> puzzles = [
  // 三角形（すべて偶数次数：一筆書き可能）
  Puzzle('三角形', [
    Node(0.5, 0.15),
    Node(0.2, 0.8),
    Node(0.8, 0.8),
  ], [
    [0, 1], [1, 2], [2, 0],
  ]),
  // 封筒（家形）：奇数次数の点が2つ → 一筆書き可能
  Puzzle('封筒', [
    Node(0.2, 0.8), // 0 左下
    Node(0.8, 0.8), // 1 右下
    Node(0.2, 0.4), // 2 左上
    Node(0.8, 0.4), // 3 右上
    Node(0.5, 0.15), // 4 屋根の頂点
  ], [
    [0, 1], [0, 2], [1, 3], [2, 3], // 四角
    [2, 4], [3, 4], // 屋根
    [0, 3], [1, 2], // ×（対角線）
  ]),
];
