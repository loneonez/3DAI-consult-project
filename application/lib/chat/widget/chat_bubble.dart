import 'dart:ui';
import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isMe;

  const ChatBubble({super.key, required this.message, required this.isMe});

  @override
  Widget build(BuildContext context) {
    // 💡 アイコンのサイズと余白を計算（合計 44px 程度の余白を作るよ）
    const double avatarRadius = 18;
    const double avatarMargin = 8;
    const double iconSpace = (avatarRadius * 2) + avatarMargin;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10.0),
      child: Row(
        // 自分なら右、相手なら左に寄せる
        mainAxisAlignment:
            isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- 💡 ここから余白のロジック ---
          if (!isMe) ...[
            // 相手の時はアイコンを表示
            const CircleAvatar(
              backgroundColor: Colors.white24,
              child: Icon(Icons.face, color: Colors.white),
              radius: avatarRadius,
            ),
            const SizedBox(width: avatarMargin),
          ] else ...[
            // 💡 自分の時は、アイコンが表示されるはずの場所に「透明な隙間」を作る！
            // これで、自分のメッセージが左端まで突き抜けるのを防ぐよ
            const SizedBox(width: iconSpace),
          ],

          Flexible(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    // 💡 ゆうたくん好みの色に調整：自分は緑系、相手は白系のガラス
                    color: isMe
                        ? const Color(0xFF38EF7D).withOpacity(0.25) // エメラルドガラス
                        : Colors.white.withOpacity(0.15), // ホワイトガラス
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isMe
                          ? const Color(0xFF38EF7D).withOpacity(0.3)
                          : Colors.white.withOpacity(0.2),
                    ),
                  ),
                  child: Text(
                    message,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // --- 💡 バランス調整 ---
          if (!isMe)
            // 相手のメッセージが短い時、右側に同じ分だけ余白を設けて中央に寄せる
            const SizedBox(width: iconSpace),
        ],
      ),
    );
  }
}
