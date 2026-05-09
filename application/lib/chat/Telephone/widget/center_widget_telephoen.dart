import 'dart:ui'; // 💡 ImageFilter（ぼかし）を使うために必須！
import 'package:flutter/material.dart';

class CenterWidgetTelephoen extends StatefulWidget {
  const CenterWidgetTelephoen({super.key});

  @override
  State<CenterWidgetTelephoen> createState() => _CenterWidgetTelephoenState();
}

class _CenterWidgetTelephoenState extends State<CenterWidgetTelephoen> {
  // 💡 消音状態を管理する変数
  bool isMuted = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // --- 1段目：メイン操作 ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // 🎤 消音ボタン（専用デザイン）
              _buildMenuTelephoneButton(
                context,
                icon: isMuted ? Icons.mic_off : Icons.mic,
                label: '消音',
                onTap: () => setState(() {
                  isMuted = !isMuted;
                }),
              ),
              // 💬 チャットボタン
              _buildMenuButton(
                context,
                icon: Icons.chat_bubble_outline,
                label: 'チャット',
                onTap: () => debugPrint('チャットモードへ'),
              ),
              // 🔊 スピーカーボタン
              _buildMenuButton(
                context,
                icon: Icons.volume_up,
                label: 'スピーカー',
                onTap: () => debugPrint('スピーカー切替'),
              ),
            ],
          ),

          const SizedBox(height: 30), // 💡 段間の余白

          // --- 2段目：追加機能 ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // 📈 ボイス調整
              _buildMenuButton(
                context,
                icon: Icons.graphic_eq,
                label: 'ボイス',
                onTap: () => debugPrint('声の調整'),
              ),
              // 🎥 ビデオ/3D切替
              _buildMenuButton(
                context,
                icon: Icons.videocam,
                label: 'ビデオ',
                onTap: () => debugPrint('3Dモデル表示'),
              ),
              // 📜 会話ログ
              _buildMenuButton(
                context,
                icon: Icons.history,
                label: 'ログ',
                onTap: () => debugPrint('会話履歴を表示'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 💡 通常のガラス調ボタンを作る関数
  Widget _buildMenuButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: ClipOval(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // 💡 ガラスのぼかし
              child: Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.1), // 💡 薄い白ガラス
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3), // 💡 ガラスの縁取り
                    width: 1.5,
                  ),
                ),
                child: Icon(icon, color: Colors.white, size: 32),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  // 💡 消音専用のガラス調ボタン（状態によって色が変わる）
  Widget _buildMenuTelephoneButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: ClipOval(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: AnimatedContainer(
                // 💡 色の変化を滑らかに
                duration: const Duration(milliseconds: 200),
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  // 💡 消音中は「赤ガラス」、通常は「白ガラス」
                  color: isMuted
                      ? Colors.redAccent.withOpacity(0.3)
                      : Colors.white.withOpacity(0.1),
                  border: Border.all(
                    color: isMuted
                        ? Colors.redAccent.withOpacity(0.5)
                        : Colors.white.withOpacity(0.3),
                    width: 1.5,
                  ),
                  boxShadow: isMuted
                      ? [
                          BoxShadow(
                            color: Colors.redAccent.withOpacity(0.2),
                            blurRadius: 10,
                            spreadRadius: 1,
                          )
                        ]
                      : [],
                ),
                child: Icon(
                  icon,
                  // 💡 アイコンも状態に合わせて色変え
                  color: isMuted ? Colors.redAccent : Colors.white,
                  size: 32,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
