// lib/splash/screen/splash_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
// 💡 main.dart で定義した AuthRoot を使うために、main.dart をインポート
import 'package:application/main.dart'; 

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // 💡 起動と同時にカウントダウン（2秒待機）を開始
    _navigateToNext();
  }

  // 💡 ① 演出用のロジック：2秒待ってから判定画面へバトンタッチ
  Future<void> _navigateToNext() async {
    // 2秒間ロゴを見せるための待機時間
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    // 💡 ここでログイン判定はせず、判定のプロである「AuthRoot」に飛ばす
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const AuthRoot()),
    );
  } // 👈 このカッコで関数がしっかり終わっていることが大事！

  // 💡 ② 画面のデザイン（演出部分）：Dartはこの build メソッドを絶対に見つけたい
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1C29), // アプリの背景色
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // キラキラしたアイコン
            const Icon(
              Icons.auto_awesome,
              size: 80,
              color: Color(0xFF38EF7D),
            ),
            const SizedBox(height: 20),
            // アプリのタイトル
            const Text(
              "Welcome AI",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
              ),
            ),
            const SizedBox(height: 20),
            // 読み込み中のインジケーター
            const SizedBox(
              width: 100,
              child: LinearProgressIndicator(
                backgroundColor: Colors.white10,
                color: Color(0xFF38EF7D),
              ),
            ),
          ],
        ),
      ),
    );
  }
}