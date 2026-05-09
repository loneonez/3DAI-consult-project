import 'package:application/chat/screen/chat_screen.dart';
import 'package:application/startscreen/screen/start_screen.dart';
import 'package:flutter/material.dart';
import 'package:application/home/widget/menu_button.dart';
import 'package:application/3dscreen/screen/ai_screen.dart';
// 💡 今後 ChatScreen などをインポートしてね

class MenuSelectionScreen extends StatelessWidget {
  const MenuSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E), // 💡 ホームと共通の背景色
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Select Mode',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 50),

              // 💡 横2列のグリッド状に配置
              Wrap(
                spacing: 20, // 💡 横の間隔
                runSpacing: 20, // 💡 縦の間隔
                children: [
                  MenuButton(
                    label: 'Talk',
                    icon: Icons.record_voice_over,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AiScreen(),
                        ),
                      );
                    },
                  ),
                  MenuButton(
                    label: 'Chat',
                    icon: Icons.chat_bubble_outline,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ChatScreen(),
                        ),
                      );
                    },
                  ),
                  MenuButton(
                    label: 'Settings',
                    icon: Icons.settings_outlined,
                    onTap: () {},
                  ),
                  MenuButton(
                    label: 'Others',
                    icon: Icons.more_horiz,
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 50),
              // 💡 戻るボタン
              TextButton(
                onPressed: () {
                  // 💡 push ではなく popUntil を使うよ！
                  // 意味：一番最初の画面（StartScreen）まで、上に重なっている画面を全部剥がす！
                  Navigator.of(context).popUntil((route) => route.isFirst);

                  debugPrint("--- 🏠 一番最初の画面まで戻りました ---");
                },
                child: const Text(
                  'Back',
                  style: TextStyle(color: Colors.white54),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
