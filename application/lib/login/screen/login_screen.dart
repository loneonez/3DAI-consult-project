// lib/auth/screen/login_screen.dart
import 'dart:ui';
import 'package:application/login/widget/login_button.dart';
import 'package:application/signup/screen/sign_up_screen.dart';
import 'package:application/startscreen/screen/start_screen.dart';
import 'package:application/usersetup/screen/user_setup_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // メールアドレス入力用のコントローラー
  final _emailController = TextEditingController();
  // パスワード入力用のコントローラー
  final _passwordController = TextEditingController();

  // 💡 ① 既存ユーザーのログイン処理専用の関数
  Future<void> _handleLogin() async {
    // ボタンを押した瞬間にキーボードを閉じて入力を確定させる
    FocusScope.of(context).unfocus();

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    // 入力チェック：空の場合は処理を中断
    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("メールとパスワードを入力してください")),
      );
      return;
    }

    try {
      debugPrint("--- 🔑 ログイン開始 ---");
      // Firebaseにログインをリクエスト
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      debugPrint("--- ✅ ログイン成功 ---");

      if (!mounted) return;
      // ログイン成功時はスタート画面（メイン）へ移動
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const StartScreen()),
      );
    } catch (e) {
      // ログインに失敗した場合はエラーログを表示
      debugPrint("--- ❌ ログイン失敗: $e ---");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("メールアドレス・電話番号またはパスワードが間違っています。")),
      );
    }
  }

  // 💡 ② 新規登録画面（SignUpScreen）へ移動するだけの関数
  void _navigateToSignUp() {
    debugPrint("--- 🚀 新規登録画面へ移動します ---");
    // 新しく作った登録専用の画面へ遷移
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SignUpScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1C29),
      body: Stack(
        children: [
          // 背景の装飾（光る円）
          Positioned(
            top: 100,
            right: -50,
            child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                    color: Colors.blueAccent.withOpacity(0.2),
                    shape: BoxShape.circle)),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.white.withOpacity(0.1)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text("Welcome AI",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2)),
                        const SizedBox(height: 30),
                        // メール入力欄の表示
                        _buildGlassTextField(
                            _emailController, "Email", Icons.email),
                        const SizedBox(height: 20),
                        // パスワード入力欄の表示
                        _buildGlassTextField(
                            _passwordController, "Password", Icons.lock,
                            isObscure: true),
                        const SizedBox(height: 40),

                        // 💡 ログインボタンを表示し、専用の関数を紐付け
                        LoginButton(onTap: _handleLogin),

                        const SizedBox(height: 15),

                        // 💡 新規登録ボタンを呼ぶ
                        SignUpButton(onTap: _navigateToSignUp),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 💡 ガラス調のテキストフィールド部品（共通）
  Widget _buildGlassTextField(
      TextEditingController controller, String hint, IconData icon,
      {bool isObscure = false}) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(15)),
      child: TextField(
        controller: controller,
        obscureText: isObscure,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.white70),
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white38),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  // 💡 ① ログイン専用のボタンWidget（緑色のガラス調）
}
