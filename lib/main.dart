// =============================================================
// main.dart
// アプリの入口です。テーマ（色）を決めて、ゲーム画面を表示します。
// =============================================================

import 'package:flutter/material.dart';

import 'game/game_screen.dart';

void main() {
  runApp(const OneStrokeApp());
}

class OneStrokeApp extends StatelessWidget {
  const OneStrokeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '一筆書きゲーム',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const GameScreen(),
    );
  }
}
