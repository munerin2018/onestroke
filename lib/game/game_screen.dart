// =============================================================
// game_screen.dart
// 一筆書きゲーム本体（画面・入力・判定）。
//   ・点をタップして開始点を決め、隣の点を順にタップして辺をなぞる
//   ・同じ辺は二度通れない。全部の辺を通るとクリア
//   ・パズル切替・やり直し
// 経路判定は logic.dart、描画は graph_painter.dart に分けています。
// =============================================================

import 'package:flutter/material.dart';

import 'graph_painter.dart';
import 'logic.dart';
import 'models.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  int _puzzleIndex = 0;
  final Set<String> _used = {};
  int? _current; // 現在地のノード
  String _message = '点をタップして開始しよう';

  Puzzle get _puzzle => puzzles[_puzzleIndex];

  void _reset() {
    setState(() {
      _used.clear();
      _current = null;
      _message = '点をタップして開始しよう';
    });
  }

  void _selectPuzzle(int i) {
    setState(() {
      _puzzleIndex = i;
      _used.clear();
      _current = null;
      _message = '点をタップして開始しよう';
    });
  }

  // タップ位置にいちばん近いノードを探す（一定距離内なら採用）。
  int? _nearestNode(Offset local, Size size) {
    int? best;
    double bestDist = 30; // しきい値（px）
    for (int i = 0; i < _puzzle.nodes.length; i++) {
      final n = _puzzle.nodes[i];
      final p = Offset(n.x * size.width, n.y * size.height);
      final d = (p - local).distance;
      if (d < bestDist) {
        bestDist = d;
        best = i;
      }
    }
    return best;
  }

  void _onTapNode(int node) {
    // まだ開始していない → 開始点に設定
    if (_current == null) {
      setState(() {
        _current = node;
        _message = '隣の点へ進もう';
      });
      return;
    }
    // 進めるか判定
    if (canTraverse(_puzzle.edges, _used, _current!, node)) {
      setState(() {
        _used.add(edgeKey(_current!, node));
        _current = node;
        if (isComplete(_puzzle.edges, _used)) {
          _message = '🎉 クリア！一筆書き成功！';
        } else {
          _message = '残り ${_puzzle.edges.length - _used.length} 本';
        }
      });
    } else {
      setState(() => _message = 'そこへは進めません（辺が無い or 通過済み）');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('一筆書きゲーム'),
        actions: [
          IconButton(onPressed: _reset, icon: const Icon(Icons.refresh), tooltip: 'やり直し'),
        ],
      ),
      body: Column(
        children: [
          // パズル選択
          Padding(
            padding: const EdgeInsets.all(8),
            child: Wrap(
              spacing: 8,
              children: List.generate(puzzles.length, (i) {
                return ChoiceChip(
                  label: Text(puzzles[i].name),
                  selected: i == _puzzleIndex,
                  onSelected: (_) => _selectPuzzle(i),
                );
              }),
            ),
          ),
          Text(_message,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: AspectRatio(
                aspectRatio: 1,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final size = Size(constraints.maxWidth, constraints.maxHeight);
                    return GestureDetector(
                      onTapDown: (d) {
                        final node = _nearestNode(d.localPosition, size);
                        if (node != null) _onTapNode(node);
                      },
                      child: CustomPaint(
                        painter: GraphPainter(
                          puzzle: _puzzle,
                          used: _used,
                          current: _current,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: Text('点 → 隣の点 と順にタップ。全部の線をなぞればクリア',
                style: TextStyle(color: Colors.black54, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}
