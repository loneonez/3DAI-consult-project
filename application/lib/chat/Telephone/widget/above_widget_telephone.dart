import 'dart:async'; // タイマー機能を使うために必要
import 'package:flutter/material.dart';

class AboveScreenTelephone extends StatefulWidget {
  const AboveScreenTelephone({super.key});

  @override
  State<AboveScreenTelephone> createState() => _AboveScreenTelephoneState();
}

class _AboveScreenTelephoneState extends State<AboveScreenTelephone> {
  // 通話開始からの経過秒数を保存する変数
  int _seconds = 0;
  // 時間を刻むためのタイマー
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // 画面が開いたらすぐにタイマーを開始する
    _startTimer();
  }

  @override
  void dispose() {
    // 画面を閉じるときにタイマーを止める（これを忘れるとアプリが重くなるよ！）
    _timer?.cancel();
    super.dispose();
  }

  // タイマーを動かすロジック
  void _startTimer() {
    // 1秒ごとに実行するタイマーを設定
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        // 1秒ずつカウントアップ！
        _seconds++;
      });
    });
  }

  // 秒数を「00:00」の形式に変換する魔法のロジック
  String _formatDuration(int seconds) {
    // 分を計算（60で割った整数）
    String minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    // 残りの秒数を計算（60で割った余り）
    String secs = (seconds % 60).toString().padLeft(2, '0');
    return "$minutes:$secs";
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min, // 必要な高さだけ使う
        children: [
          // 1. 名前を表示（条件通り、とりあえず大きく表示！）
          const Text(
            'パートナーの名前',
            style: TextStyle(
              fontSize: 32, // 大きめのフォント
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          
          const SizedBox(height: 8), // 名前と時間の間のスキマ

          // 2. 通話時間を表示（00:00形式）
          Text(
            _formatDuration(_seconds),
            style: const TextStyle(
              fontSize: 18,
              color: Colors.white70, // 少し薄い白でおしゃれに
              letterSpacing: 1.2,    // 文字の間隔を少し広げて見やすく
            ),
          ),
        ],
      ),
    );
  }
}