// ロジック（logic.dart）とパズルの自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:onestroke/game/logic.dart';
import 'package:onestroke/game/models.dart';

void main() {
  final edges = [
    [0, 1], [1, 2], [2, 0],
  ];

  group('辺のキーと存在', () {
    test('無向辺は同じキー', () {
      expect(edgeKey(0, 1), edgeKey(1, 0));
    });
    test('辺の有無', () {
      expect(edgeExists(edges, 0, 1), isTrue);
      expect(edgeExists(edges, 0, 2), isTrue);
      expect(edgeExists(edges, 0, 3), isFalse); // 存在しない辺
    });
  });

  group('通過判定', () {
    test('辺があり未使用なら進める', () {
      expect(canTraverse(edges, {}, 0, 1), isTrue);
    });
    test('通過済みは進めない', () {
      expect(canTraverse(edges, {edgeKey(0, 1)}, 0, 1), isFalse);
    });
    test('辺が無い所へは進めない', () {
      final square = [
        [0, 1], [1, 2], [2, 3], [3, 0],
      ];
      expect(canTraverse(square, {}, 0, 2), isFalse); // 対角線は無い
    });
  });

  group('クリア判定', () {
    test('全部通ればクリア', () {
      final used = {edgeKey(0, 1), edgeKey(1, 2), edgeKey(2, 0)};
      expect(isComplete(edges, used), isTrue);
    });
    test('一部残っていれば未クリア', () {
      expect(isComplete(edges, {edgeKey(0, 1)}), isFalse);
    });
  });

  group('オイラー路', () {
    test('三角形は一筆書き可能（全偶数次数）', () {
      expect(hasEulerPath(3, edges), isTrue);
    });
    test('収録パズルはすべて一筆書き可能', () {
      for (final p in puzzles) {
        expect(hasEulerPath(p.nodes.length, p.edges), isTrue);
      }
    });
  });
}
