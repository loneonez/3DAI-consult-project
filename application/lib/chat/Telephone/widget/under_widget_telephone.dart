import 'package:flutter/material.dart';
import 'dart:ui' as ui; // ぼかしフィルター(ImageFilter)を使うために必要

class UnderWidgetTelephone extends StatelessWidget {
  const UnderWidgetTelephone({super.key});

  @override
  Widget build(BuildContext context) {
    // ボタンを画面の左右真ん中に配置する
    return Center(
      child: GestureDetector(
        onTap: () async {
          // 1. iOS風の「終了中画面」を表示
          showDialog(
            context: context,
            barrierDismissible: false, // 勝手に閉じないようにロック
            barrierColor: Colors.black.withOpacity(0.3), // 背景を少し暗くする
            builder: (context) {
              // 画面全体をぼかすフィルター
              return BackdropFilter(
                filter: ui.ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0), // ぼかしの強さ
                child: Dialog(
                  backgroundColor: Colors.transparent, // ダイアログ自体の色は透明に！
                  elevation: 0, // 影も消す
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 2. iOSっぽいクルクル回るインジケーター（白）
                      const CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 3, // 少し細くして上品に
                      ),
                      const SizedBox(height: 20),
                      // 3. テキスト表示
                      const Text(
                        "通話を終了中...",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2, // 文字間隔を広げておしゃれに
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );

          // 4. 余韻を持たせるために1.5秒待つ（1秒だと少し早いかも）
          await Future.delayed(const Duration(milliseconds: 1500));

          // 5. ダイアログを消す（1回目のpop）
          if (context.mounted) {
            Navigator.pop(context);
          }

          // 6. 通話画面を閉じて元の画面に戻る（2回目のpop）
          if (context.mounted) {
            Navigator.pop(context);
          }
        },

        // ボタンのデザイン部分
        child: Container(
          // メニューボタン(70px)より少し大きくして、一番目立たせる
          width: 80,
          height: 80,

          // 装飾の設定
          decoration: const BoxDecoration(
            color: Colors.red, // リクエスト通りの「赤」！
            shape: BoxShape.circle, // まんまるにする
            // うっすら影をつけて、ボタンらしく立体的に見せる
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),

          // アイコンの設定（受話器を置くマーク）
          child: const Icon(
            Icons.call_end, // 通話終了のアイコン
            color: Colors.white, // 赤背景に映える白
            size: 40, // アイコンも大きめに
          ),
        ),
      ),
    );
  }
}
