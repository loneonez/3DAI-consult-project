import 'dart:ui';
import 'package:flutter/material.dart';

class UserSetupScreen extends StatefulWidget {
  const UserSetupScreen({super.key});

  @override
  State<UserSetupScreen> createState() => _UserSetupScreenState();
}

class _UserSetupScreenState extends State<UserSetupScreen> {
  // 💡 ユーザーの名前を入力するコントローラー
  final _nameController = TextEditingController();

  // 💡 選択された性格を保存する変数
  String _selectedPersonality = "おしとやか";

  // 💡 性格のリスト
  final List<String> _personalities = ["おしとやか", "ツンデレ", "元気いっぱい", "クール", "甘えん坊"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1C29), // ミッドナイトブルー
      body: Stack(
        children: [
          // 背景の装飾（ログイン画面と統一）
          Positioned(
            bottom: -50,
            left: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                color: const Color(0xFF38EF7D).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(30),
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Center(
                          child: Text(
                            "Partner Setup",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),

                        // --- 💡 あなたの名前 ---
                        const Text("あなたの名前", style: TextStyle(color: Colors.white70, fontSize: 14)),
                        const SizedBox(height: 10),
                        _buildGlassTextField(_nameController, "例：ゆうたくん"),
                        
                        const SizedBox(height: 30),

                        // --- 💡 AIの性格選択 ---
                        const Text("AIの性格", style: TextStyle(color: Colors.white70, fontSize: 14)),
                        const SizedBox(height: 15),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: _personalities.map((p) => _buildPersonalityChip(p)).toList(),
                        ),

                        const SizedBox(height: 40),

                        // --- 💡 はじめるボタン ---
                        GestureDetector(
                          onTap: () {
                            // TODO: ここでFirestoreに保存する処理を追加するよ！
                            debugPrint("名前: ${_nameController.text}, 性格: $_selectedPersonality");
                            Navigator.pop(context); // 一旦戻る
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            decoration: BoxDecoration(
                              color: const Color(0xFF38EF7D).withOpacity(0.2),
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(color: const Color(0xFF38EF7D).withOpacity(0.4)),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF38EF7D).withOpacity(0.1),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                "設定を完了してはじめる",
                                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ),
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

  // 💡 ガラス調のテキスト入力欄
  Widget _buildGlassTextField(TextEditingController controller, String hint) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15),
      ),
      child: TextField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white38),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
        ),
      ),
    );
  }

  // 💡 性格を選ぶためのチップ
  Widget _buildPersonalityChip(String label) {
    bool isSelected = _selectedPersonality == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedPersonality = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected 
              ? const Color(0xFF38EF7D).withOpacity(0.3) 
              : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected 
                ? const Color(0xFF38EF7D).withOpacity(0.5) 
                : Colors.white.withOpacity(0.1),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white60,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}