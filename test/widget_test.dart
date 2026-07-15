// 画面が表示されることを確認する簡単なテストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:onestroke/main.dart';

void main() {
  testWidgets('パズル選択と案内が表示される', (WidgetTester tester) async {
    await tester.pumpWidget(const OneStrokeApp());
    await tester.pump();

    expect(find.text('一筆書きゲーム'), findsOneWidget);
    expect(find.text('三角形'), findsOneWidget);
    expect(find.text('封筒'), findsOneWidget);
  });
}
