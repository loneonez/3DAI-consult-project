import 'package:application/3dscreen/screen/ai_screen.dart';
import 'package:flutter/material.dart';

class SettingsMenuWidget extends StatelessWidget {
  const SettingsMenuWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min, // 内容に合わせた高さにする
      children: [
        ListTile(
          leading: const Icon(Icons.history),
          title: const Text('会話する（仮）'),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AiScreen()),
            );
            // ここにログ画面への遷移などを書く
          },
        ),
        ListTile(
          leading: const Icon(Icons.face),
          title: const Text('AI設定'),
          onTap: () => Navigator.pop(context),
        ),
      ],
    );
  }
}
