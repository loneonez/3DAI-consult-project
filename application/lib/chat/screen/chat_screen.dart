import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:application/chat/widget/chat_bubble.dart';
import 'package:application/chat/widget/above_screen.dart';
import 'package:application/chat/widget/typing_bubble.dart';
import 'dart:ui'; // 💡 ガラスのぼかし（ImageFilter）に必須！

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  bool _isTyping = false;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _currentUserid = 'userId';
  final String _aiId = 'Aichan';
  final List<Map<String, dynamic>> _messages = [];

  // 💡 APIキーを設定してね
  static const _apiKey = 'YOUR_GEMINI_API_KEY';
  late final GenerativeModel _model;
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  // 💡 スクロール量を保持する変数
  double _scrollOffset = 0.0;

  @override
  void initState() {
    super.initState();
    // Geminiモデルの初期化（2.5-flashを使用）
    _model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: _apiKey);

    // 💡 スクロール検知リスナーを追加
    _scrollController.addListener(() {
      setState(() {
        _scrollOffset = _scrollController.offset;
      });
    });

    _loadMessages();
  }

  // 💡 リソース解放（タイマーやコントローラーを破棄）
  @override
  void dispose() {
    _scrollController.dispose();
    _controller.dispose();
    super.dispose();
  }

  // 一番下までスクロールさせる
  void _scrollBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // Firestoreにメッセージを保存する
  Future<void> _saveMessageToFirestore({
    required String senderId,
    required String text,
  }) async {
    try {
      await _firestore
          .collection('users')
          .doc(_currentUserid)
          .collection('ai_chat_messages')
          .add({
        'senderId': senderId,
        'text': text,
        'timestamp': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint("保存エラー: $e");
    }
  }

  // 過去のメッセージを読み込む
  void _loadMessages() {
    _firestore
        .collection('users')
        .doc(_currentUserid)
        .collection('ai_chat_messages')
        .orderBy('timestamp', descending: false)
        .snapshots()
        .listen((snapshot) {
      if (mounted) {
        setState(() {
          _messages.clear();
          for (var doc in snapshot.docs) {
            final data = doc.data();
            _messages.add({
              "text": data['text'],
              "isMe": data['senderId'] == _currentUserid,
            });
          }
        });
        _scrollBottom();
      }
    });
  }

  // メッセージ送信
  void _sendMessage() async {
    if (_controller.text.isEmpty) return;
    final userMessage = _controller.text;
    _controller.clear();

    // 自分のメッセージを保存
    await _saveMessageToFirestore(senderId: _currentUserid, text: userMessage);

    // 入力中アニメーション開始
    setState(() {
      _isTyping = true;
    });
    _scrollBottom();

    try {
      // 💡 プロンプトを組み合わせてAIに送信
      final content = [
        Content.text("あなたはゆうたくんのパートナーです。短く、親しみやすく答えてください。"),
        Content.text(userMessage),
      ];

      final response = await _model.generateContent(content);
      final aiResponseText = response.text ?? '...';

      // AIの返事を保存
      await _saveMessageToFirestore(senderId: _aiId, text: aiResponseText);
    } catch (e) {
      debugPrint("AIエラー: $e");
    } finally {
      if (mounted) {
        setState(() {
          _isTyping = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 💡 ガラス調が映えるミッドナイトカラー
      backgroundColor: const Color(0xFF1A1C29),
      body: SafeArea(
        child: Stack(
          // 💡 Stackで要素を重ねる
          children: [
            // --- 1. 背景のメインコンテンツ（チャットリスト） ---
            Column(
              children: [
                const SizedBox(height: 70), // 💡 ヘッダーの初期余白分を少し広めに確保
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: _messages.length + (_isTyping ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (_isTyping && index == _messages.length) {
                        return const TypingBubble();
                      }
                      return ChatBubble(
                        message: _messages[index]["text"],
                        isMe: _messages[index]["isMe"],
                      );
                    },
                  ),
                ),
                _buildInputArea(), // 💡 下の入力欄
              ],
            ),

            // --- 2. 前面に重なるヘッダー（ここに情報を渡す！） ---
            AboveScreen(
              scrollOffset: _scrollOffset,
              // 💡 ここがポイント！今のリストがどれだけ長いかをヘッダーに教えるよ
              maxScrollExtent: _scrollController.hasClients
                  ? _scrollController.position.maxScrollExtent
                  : 0.0,
            ),
          ],
        ),
      ),
    );
  }

  // 入力欄のウィジェット
  Widget _buildInputArea() {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            border:
                Border(top: BorderSide(color: Colors.white.withOpacity(0.1))),
          ),
          child: Row(
            children: [
              const Icon(Icons.add, color: Colors.white70),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: TextField(
                    controller: _controller,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      hintText: 'メッセージを入力',
                      hintStyle: TextStyle(color: Colors.white38),
                      border: InputBorder.none,
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send, color: Colors.blueAccent),
                onPressed: _sendMessage,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
