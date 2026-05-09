import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:audioplayers/audioplayers.dart';

class VoiceManager {
  final AudioPlayer _audioPlayer = AudioPlayer();

  // 💡 ここでキャラクターを選べるよ！
  // 2: 四国めたん（あまあま）
  // 3: ずんだもん（ノーマル）
  final int speakerId = 2; 

  Future<void> speak(String text) async {
    if (text.isEmpty) return;

    try {
      // 1. 音声合成のためのクエリを作成
      final queryResponse = await http.post(
        Uri.parse('https://voicevox_proxy.tuna2.pw/audio_query?text=${Uri.encodeComponent(text)}&speaker=$speakerId'),
      );

      if (queryResponse.statusCode == 200) {
        // 2. クエリを元に音声データを生成
        final voiceResponse = await http.post(
          Uri.parse('https://voicevox_proxy.tuna2.pw/synthesis?speaker=$speakerId'),
          headers: {'Content-Type': 'application/json'},
          body: queryResponse.body,
        );

        if (voiceResponse.statusCode == 200) {
          // 3. 届いた音声データを再生！
          final Uint8List audioData = voiceResponse.bodyBytes;
          await _audioPlayer.play(BytesSource(audioData));
        }
      }
    } catch (e) {
      print('音声合成エラー: $e');
    }
  }
}