import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';

class MikeWidget extends StatefulWidget {
  final Function(String) onResult;
  const MikeWidget({super.key, required this.onResult});

  @override
  State<MikeWidget> createState() => _MikeWidgetState();
}

class _MikeWidgetState extends State<MikeWidget> {
  final SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;
  String _lastWords = "";
  bool _isHandsFree = false;
  bool _isListening = false;
  bool _isMuted = false; // 💡 消音モードのフラグ

  @override
  void initState() {
    super.initState();
    _initSpeech();
  }

  void _initSpeech() async {
    _speechEnabled = await _speechToText.initialize(
      onError: (val) => setState(() => _isListening = false),
      onStatus: (val) =>
          setState(() => _isListening = _speechToText.isListening),
    );
    setState(() {});
  }

  void _startListening() async {
    if (!_speechEnabled || _isMuted) return; // 💡 消音中は反応させない
    _lastWords = "";
    await _speechToText.listen(
      onResult: (result) {
        setState(() => _lastWords = result.recognizedWords);
        if (result.finalResult && _isHandsFree) {
          widget.onResult(result.recognizedWords);
        }
      },
      localeId: "ja_JP",
    );
  }

  void _stopListening() async {
    await _speechToText.stop();
    setState(() => _isListening = false);
    if (_lastWords.isNotEmpty && !_isHandsFree) {
      widget.onResult(_lastWords);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_lastWords.isNotEmpty) _buildSubtitle(_lastWords), // 💡 字幕風のデザイン

        GestureDetector(
          onTap: () {
            setState(() => _isMuted = !_isMuted); // 💡 1タップで消音切替
            if (_isMuted) _stopListening();
            debugPrint(_isMuted ? "消音中" : "マイク有効");
          },
          onLongPress: () {
            setState(() => _isHandsFree = !_isHandsFree); // 💡 長押しでフリーモード
            debugPrint("フリーモード: $_isHandsFree");
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              // 💡 通常は緑、認識中は赤、消音はグレー
              color: _isMuted
                  ? Colors.grey
                  : (_isListening ? Colors.redAccent : Colors.greenAccent),
              boxShadow: [
                if (_isHandsFree)
                  const BoxShadow(
                    color: Colors.white54,
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
              ],
            ),
            child: Icon(
              _isMuted
                  ? Icons.mic_off
                  : (_isHandsFree ? Icons.auto_awesome : Icons.mic),
              color: Colors.white,
              size: 40,
            ),
          ),
        ),
      ],
    );
  }

  // 映画の字幕風デザイン
  Widget _buildSubtitle(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.black26, // 極限まで薄く
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
