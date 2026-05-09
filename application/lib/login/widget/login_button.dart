// lib/widgets/custom_buttons.dart
import 'package:flutter/material.dart';

// 💡 ログイン専用のボタン部品
class LoginButton extends StatelessWidget {
  // 外部（呼ぶ側）から「押した時の処理」を受け取るための変数
  final VoidCallback onTap;

  // コンストラクタ：このボタンを呼ぶ時に onTap を必須にする
  const LoginButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // 受け取った処理を実行する
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: const Color(0xFF38EF7D).withOpacity(0.2),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: const Color(0xFF38EF7D).withOpacity(0.4)),
        ),
        child: const Center(
          child: Text(
            "Login",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

// 💡 新規登録専用のボタン部品
class SignUpButton extends StatelessWidget {
  final VoidCallback onTap;

  const SignUpButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white10),
        ),
        child: const Center(
          child: Text(
            "Sign Up",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}