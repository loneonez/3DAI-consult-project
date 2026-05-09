// lib/3dscreen/widget/above_ai_screen.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:application/widgets/glass_menu.dart'; // 💡 共通メニューをインポート

class AboveAiScren extends StatelessWidget {
  const AboveAiScren({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                const Text('AI Partner',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.list, size: 30, color: Colors.white),
                  onPressed: () => showGlassMenu(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
