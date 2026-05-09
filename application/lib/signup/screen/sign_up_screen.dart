// lib/auth/screen/sign_up_screen.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:application/usersetup/screen/user_setup_screen.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // 入力内容を管理するコントローラー
  final _contactController = TextEditingController();
  final _passwordController = TextEditingController();

  // 💡 登録ボタンを押した時の処理
  Future<void> _handleRegister() async {
    // キーボードを閉じる
    FocusScope.of(context).unfocus();

    final contact = _contactController.text.trim();
    final password = _passwordController.text.trim();

    // 入力がある時だけFirebase登録を試みる（失敗しても次へ行く）
    if (contact.isNotEmpty && password.isNotEmpty) {
      try {
        // メールアドレス形式かチェックして登録（簡易版）
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: contact,
          password: password,
        );
        debugPrint("--- ✅ Firebaseアカウント作成成功 ---");
      } catch (e) {
        debugPrint("--- ⚠️ 登録エラー（テスト中につき無視して進みます）: $e ---");
      }
    }

    // 💡 登録の成否に関わらず、必ずセットアップ画面へ移動！
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const UserSetupScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1C29),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              ClipRRect(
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
                      children: [
                        const Text(
                          "Create Account",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 30),
                        // 📧 入力欄
                        _buildGlassTextField(_contactController,
                            "Email or Phone Number", Icons.perm_identity),
                        const SizedBox(height: 20),
                        // 🔑 パスワード欄
                        _buildGlassTextField(
                            _passwordController, "Password", Icons.lock_outline,
                            isObscure: true),
                        const SizedBox(height: 30),
                        // 🚀 登録実行ボタン
                        _buildActionButton("Register", _handleRegister),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
              // --- SNSアイコンエリア ---
              const Text("Or register with",
                  style: TextStyle(color: Colors.white54, fontSize: 14)),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSocialIcon(
                      FontAwesomeIcons.google, const Color(0xFFDB4437), () {}),
                  const SizedBox(width: 20),
                  _buildSocialIcon(FontAwesomeIcons.apple, Colors.white, () {}),
                  const SizedBox(width: 20),
                  _buildSocialIcon(
                      FontAwesomeIcons.xTwitter, Colors.white, () {}),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 以下、部品メソッド（中略）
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
          hintStyle: const TextStyle(color: Colors.white38, fontSize: 14),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  Widget _buildActionButton(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [
            const Color(0xFF38EF7D).withOpacity(0.5),
            const Color(0xFF11998E).withOpacity(0.5)
          ]),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: const Color(0xFF38EF7D).withOpacity(0.5)),
        ),
        child: Center(
            child: Text(label,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold))),
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.05),
            border: Border.all(color: Colors.white.withOpacity(0.1))),
        child: Icon(icon, color: color, size: 25),
      ),
    );
  }
}
