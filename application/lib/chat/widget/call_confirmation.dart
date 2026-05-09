import 'dart:ui';
import 'package:application/chat/Telephone/screen/telephone_screen.dart';
import 'package:flutter/material.dart';

class CallConfirmDialog extends StatelessWidget {
  const CallConfirmDialog({super.key});

  @override
  Widget build(BuildContext context) {
    // 💡 ダイアログ本体を透明にして、自作のガラスパネルを乗せるよ
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // 背景をぼかす
      child: Dialog(
        backgroundColor: Colors.transparent, // 💡 枠を消すために透明に
        elevation: 0,
        child: Container(
          padding: const EdgeInsets.all(24.0),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1), // 💡 超薄い白のガラス
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 💡 電話マークの背景もガラス調に
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white.withOpacity(0.3)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.05),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(Icons.phone_in_talk,
                    size: 40, color: Colors.white),
              ),
              const SizedBox(height: 20),

              const Text(
                '通話を開始しますか？',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'AIパートナーと音声で会話します',
                style: TextStyle(fontSize: 13, color: Colors.white70),
              ),
              const SizedBox(height: 30),

              // 💡 ボタンエリア
              Row(
                children: [
                  // --- やめるボタン（黒系のガラス） ---
                  Expanded(
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4), // 💡 黒系のガラス
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: const Center(
                          child: Text(
                            'やめる',
                            style: TextStyle(
                                color: Colors.white70,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  // --- かけるボタン（緑系の発光ガラス） ---
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context); // ダイアログを閉じる
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const TelephoneScreen()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          // 💡 ゆうたくんのメインカラー（エメラルドグリーン）
                          color: const Color(0xFF38EF7D).withOpacity(0.25),
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                              color: const Color(0xFF38EF7D).withOpacity(0.4)),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF38EF7D).withOpacity(0.1),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text(
                            'かける',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
