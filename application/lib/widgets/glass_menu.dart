// lib/widgets/glass_menu.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:application/home/screen/menu_selection_screen.dart';
import 'package:application/chat/screen/chat_screen.dart';

// 💡 どこからでも呼べるように「トップレベル関数」にするよ
void showGlassMenu(BuildContext context) {
  showDialog(
    context: context,
    barrierColor: Colors.black.withOpacity(0.8),
    builder: (context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Center(
          child: Container(
            width: MediaQuery.of(context).size.width * 0.8,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withOpacity(0.2)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "MENU",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 4),
                ),
                const SizedBox(height: 20),
                GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 1.2,
                  children: [
                    _buildMenuButton(context, Icons.home, "Home", () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const MenuSelectionScreen()));
                    }),
                    _buildMenuButton(context, Icons.chat, "Chat", () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const ChatScreen()));
                    }),
                    _buildMenuButton(context, Icons.settings, "Settings", () => debugPrint("Settings")),
                    _buildMenuButton(context, Icons.more_horiz, "Other", () => debugPrint("Other")),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

// 💡 ボタンの見た目もここに引っ越し
Widget _buildMenuButton(BuildContext context, IconData icon, String label, VoidCallback onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.5)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 30),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 14)),
        ],
      ),
    ),
  );
}