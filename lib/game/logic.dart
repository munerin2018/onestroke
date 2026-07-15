// =============================================================
// logic.dart
// 一筆書きゲームの計算部分（純粋なロジック）。
//   ・辺のキー化（無向辺を一意の文字列に）
//   ・2点が辺で結ばれているか／その辺が未使用か
//   ・全部の辺を通ったか（クリア判定）
//   ・各点の次数・一筆書き可能か（オイラー路の存在判定）
// Flutter に依存しないので、test/logic_test.dart で検証できます。
// =============================================================

// 無向辺 (a,b) を一意の文字列キーにする（小さい番号-大きい番号）。
String edgeKey(int a, int b) {
  final lo = a < b ? a : b;
  final hi = a < b ? b : a;
  return '$lo-$hi';
}

// 辺の一覧に (a,b) が含まれるか。
bool edgeExists(List<List<int>> edges, int a, int b) {
  final key = edgeKey(a, b);
  return edges.any((e) => edgeKey(e[0], e[1]) == key);
}

// current から target へ進めるか（辺があり、まだ通っていない）。
bool canTraverse(List<List<int>> edges, Set<String> used, int current, int target) {
  if (current == target) return false;
  if (!edgeExists(edges, current, target)) return false;
  return !used.contains(edgeKey(current, target));
}

// すべての辺を通ったか。
bool isComplete(List<List<int>> edges, Set<String> used) {
  for (final e in edges) {
    if (!used.contains(edgeKey(e[0], e[1]))) return false;
  }
  return true;
}

// 各ノードの次数（つながっている辺の数）。
List<int> degrees(int nodeCount, List<List<int>> edges) {
  final deg = List<int>.filled(nodeCount, 0);
  for (final e in edges) {
    deg[e[0]]++;
    deg[e[1]]++;
  }
  return deg;
}

// 一筆書きできるか（オイラー路の存在）：
// 奇数次数の点が 0個（閉路）か 2個（開いた路）なら可能。
// ※連結であることが前提（収録パズルは連結）。
bool hasEulerPath(int nodeCount, List<List<int>> edges) {
  final deg = degrees(nodeCount, edges);
  final odd = deg.where((d) => d.isOdd).length;
  return odd == 0 || odd == 2;
}
