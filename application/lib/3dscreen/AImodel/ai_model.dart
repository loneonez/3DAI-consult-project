import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

class AiModel extends StatefulWidget {
  final String emotion;

  const AiModel({super.key, required this.emotion});

  @override
  State<AiModel> createState() => _AiModelState();
}

class _AiModelState extends State<AiModel> {
  @override
  Widget build(BuildContext context) {
    String animationName = 'mixamo.com';

    return ModelViewer(
      src: 'assets/models/aimodel_3d.glb',

      loading: Loading.eager,

      // 💡 「剥げ（透過バグ）」対策：iOS/Androidでのレンダリングを安定させる
      // これを入れると、髪の毛が透明になる現象が抑えられることがあるよ
      ar: false,

      backgroundColor: Colors.transparent,

      // 💡 勝手にくるくる回るのを防ぐ（最初は false で落ち着かせよう）
      autoRotate: false,

      cameraControls: true,

      // 💡 指で触った時に「ここを触って！」という手のアニメーションを出さない
      interactionPrompt: InteractionPrompt.none,

      // 💡 Mixamoのアニメーション名をセット
      animationName: animationName,

      // 自動再生をON
      autoPlay: true,
      // アニメーションの切り替えを滑らかに
      animationCrossfadeDuration: 500,

      // 💡 カメラの初期位置を固定して、キャラがどっかに行かないようにする
      cameraOrbit: "0deg 75deg 105%",
      fieldOfView: "30deg",
    );
  }
}
