import 'package:flutter/material.dart';

class TypingBubble extends StatelessWidget {
  const TypingBubble({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start, // 左寄せ（AI側）
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // アイコン（ChatBubbleと同じもの）
          const CircleAvatar(
            backgroundImage: AssetImage('assets/ai_icon.png'),
            radius: 18,
          ),
          const SizedBox(width: 8),

          // 考え中吹き出し
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white, // 背景色
              // ❌ 間違い: border: [ ... ]
              // ⭕️ 正解: borderRadius: BorderRadius.only(...)
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomLeft: Radius.circular(4), // 左下を尖らせる（しっぽ）
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 小さなクルクルを表示
                const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  "入力中...",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
