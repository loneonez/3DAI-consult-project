// lib/chat/widget/above_screen.dart

import 'dart:ui';
import 'package:application/chat/Telephone/screen/telephone_screen.dart';
import 'package:application/chat/widget/settingsmenu_widget.dart';
import 'package:flutter/material.dart';
import 'package:popover/popover.dart';
import 'package:application/widgets/glass_menu.dart';
import 'package:application/chat/widget/call_confirmation.dart';

class AboveScreen extends StatelessWidget {
  final double scrollOffset;
  final double maxScrollExtent; // 💡 最大スクロール量を受け取るように追加

  const AboveScreen({
    super.key,
    this.scrollOffset = 0,
    this.maxScrollExtent = 0,
  });

  @override
  Widget build(BuildContext context) {
    // 💡 ロジックの変更：一番下（最新）にいる時は factor = 0.0 (浮島状態)
    // 上に 80px 以上スクロール（遡る）したら factor = 1.0 (固定バー状態)
    // 逆がいい場合は、(currentOffset / 80) の計算を工夫するよ。

    // ゆうたくんの希望「上スクロールで少しずつ余白をあける」を再現：
    // 初期状態（最新メッセージ）では「固定バー」
    // 上にスクロールして過去に戻るほど「浮島」になる設定にするね。

    double distanceFromBottom = (maxScrollExtent - scrollOffset);
    // 💡 遡り量に応じて 0.0 -> 1.0 へ変化
    double factor = (distanceFromBottom / 80).clamp(0.0, 1.0);

    // 💡 遡るほど（factorが大きくなるほど）余白が広がる
    double horizontalMargin = 16 * factor;
    double borderRadius = 20 * factor;
    double topPadding = 10 * factor;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      margin: EdgeInsets.fromLTRB(
          horizontalMargin, topPadding, horizontalMargin, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            width: double.infinity,
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              // 💡 浮いている時は少し薄く、固定時は少し濃く
              color: Colors.white.withOpacity(0.2 - (factor * 0.1)),
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(
                color: Colors.white.withOpacity(0.1 + (factor * 0.1)),
              ),
            ),
            child: Row(
              children: [
                AnimatedPadding(
                  duration: const Duration(milliseconds: 150),
                  padding: EdgeInsets.only(left: (1.0 - factor) * 10),
                  child: const Text(
                    'AiName',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                    onPressed: () {
                      // 💡 切り出したWidgetをshowDialogで呼び出すだけ！
                      showDialog(
                        context: context,
                        barrierColor: Colors.black.withOpacity(0.4),
                        builder: (context) =>
                            const CallConfirmDialog(), // 💡 ここで呼ぶ！
                      );
                    },
                    icon: Icon(Icons.phone)),
                Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.list, color: Colors.white, size: 30),
                    onPressed: () => showGlassMenu(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
