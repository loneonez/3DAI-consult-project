// lib/ai/screen/ai_screen.dart
import 'dart:async' as async;
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:o3d/o3d.dart';
import 'package:application/3dscreen/widget/mike_widget.dart';
import 'package:application/3dscreen/widget/above_widget_3dai.dart';

class AiScreen extends StatefulWidget {
  const AiScreen({super.key});

  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  String _currentEmotion = "NEUTRAL";
  String _aiResponse = "準備中...";
  bool _isLoading = false;
  final O3DController _o3dController = O3DController();

  String _systemPrompt = "あなたは優しいパートナーです。";
  String _userName = "ゆうたくん";

  static const _apiKey = 'YOUR_API_KEY'; // 💡 自分のAPIキーを入れてね
  late final GenerativeModel _model;

  bool _uiVisible = true;
  async.Timer? _uiTimer;

  @override
  void initState() {
    super.initState();
    // 💡 Gemini 1.5 Flash（2.5はまだリリースされていない可能性があるので、安定版の1.5を推奨）
    _model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: _apiKey);

    _loadUserSettings();
    _startExitTimer();
  }

  void _keepUIVisible() {
    setState(() => _uiVisible = true);
    _uiTimer?.cancel();
  }

  void _startExitTimer() {
    _uiTimer?.cancel();
    _uiTimer = async.Timer(const Duration(seconds: 3), () {
      if (mounted) setState(() => _uiVisible = false);
    });
  }

  Future<void> _loadUserSettings() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      if (doc.exists) {
        setState(() {
          _userName = doc.data()?['userName'] ?? "ゆうたくん";
          _systemPrompt = doc.data()?['aiSystemPrompt'] ?? _systemPrompt;
          _aiResponse = "$_userName、待ってたよ！";
        });
      }
    }
  }

  // 💡 感情タグとアニメーションを紐付ける関数
  void _updateAnimation(String emotion) {
    setState(() {
      switch (emotion) {
        case "HAPPY":
          // 💡 play() ではなく animationName に直接入れる！
          _o3dController.animationName = "happy";
          break;
        case "TALKING":
          _o3dController.animationName = "talking.001";
          break;
        default:
          _o3dController.animationName = "mixamo.com";
      }
    });

    // 💡 7秒後に自動で待機モーションに戻る
    async.Timer(const Duration(seconds: 7), () {
      if (mounted) {
        setState(() {
          _o3dController.animationName = "mixamo.com";
        });
      }
    });
  }

  Future<void> _askAi(String text) async {
    if (text.isEmpty) return;
    setState(() {
      _isLoading = true;
      _aiResponse = "考え中...";
    });

    try {
      final content = [
        Content.text(
            "$_systemPrompt。相手の名前は$_userNameです。返信は短く、最後に[HAPPY]、[TALKING]、[NEUTRAL]などの感情タグを必ず1つ付けて。"),
        Content.text(text),
      ];

      final response = await _model.generateContent(content);
      String rawText = response.text ?? "";

      String detected = "NEUTRAL";
      if (rawText.contains("[HAPPY]")) detected = "HAPPY";
      if (rawText.contains("[TALKING]")) detected = "TALKING";

      setState(() {
        _aiResponse = rawText.replaceAll(RegExp(r'\[.*?\]'), '').trim();
        _currentEmotion = detected;
      });

      // 💡 動きを再生！
      _updateAnimation(detected);
    } catch (e) {
      setState(() => _aiResponse = "エラーが発生しました。");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1A2E),
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (_) => _keepUIVisible(),
          onTapUp: (_) => _startExitTimer(),
          child: Stack(
            children: [
              // 3Dモデル表示
              Center(
                child: O3D(
                  controller: _o3dController,
                  src: 'assets/3d_ai_app_model.glb', // 💡 新しく作ったファイル名
                  autoPlay: true,
                  autoRotate: false,
                  cameraControls: false,
                  // 💡 ここがポイント！以前のエラーを防ぐ書き方
                  cameraOrbit: CameraOrbit(180, 75, 3),
                  cameraTarget: CameraTarget(0, 1.2, 0), // 💡 顔の高さに合わせる
                ),
              ),

              if (_isLoading)
                const Center(
                    child: CircularProgressIndicator(color: Color(0xFF38EF7D))),

              // 字幕（読みやすさ重視）
              Align(
                alignment: const Alignment(0, 0.5), // 💡 キャラと被らないよう少し上に
                child: AnimatedOpacity(
                  opacity: _uiVisible ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 500),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 15, horizontal: 25),
                    margin: const EdgeInsets.symmetric(horizontal: 30),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: Colors.white24),
                      boxShadow: [
                        BoxShadow(color: Colors.black26, blurRadius: 10)
                      ],
                    ),
                    child: Text(
                      _aiResponse,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),

              // 上部パーツ
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: AnimatedOpacity(
                  opacity: _uiVisible ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 500),
                  child: const AboveAiScren(),
                ),
              ),

              // 下部パーツ（マイク）
              Positioned(
                bottom: 40,
                left: 0,
                right: 0,
                child: AnimatedOpacity(
                  opacity: _uiVisible ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 500),
                  child: MikeWidget(onResult: (val) => _askAi(val)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
