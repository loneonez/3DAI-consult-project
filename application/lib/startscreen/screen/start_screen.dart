import 'package:application/home/screen/menu_selection_screen.dart';
import 'package:flutter/material.dart';
import 'package:application/startscreen/widget/grass_button.dart';
import 'package:application/3dscreen/screen/ai_screen.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E), // 💡 深みのある紺色
      body: Stack(
        children: [
          // 背景の装飾（中央にうっすら光る円）
          Center(
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blueAccent.withOpacity(0.05),
              ),
            ),
          ),

          SafeArea(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // タイトル
                  const Text(
                    'AiName',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your Intelligent Partner',
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 100),

                  // 💡 分けた部品（GlassButton）を呼び出す！
                  GlassButton(
                    text: 'Enter World',
                    onTap: () {
                      // 💡 3D画面（AiScreen）に移動する処理
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MenuSelectionScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
