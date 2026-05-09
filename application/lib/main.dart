// lib/main.dart
import 'package:application/login/screen/login_screen.dart';
import 'package:application/splash/screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:application/startscreen/screen/start_screen.dart';

void main() async {
  // Flutterの初期化を確実に行う
  WidgetsFlutterBinding.ensureInitialized();
  // Firebaseを初期化する
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Welcome AI',
      theme: ThemeData(brightness: Brightness.dark),
      // 💡 ここがポイント！ログイン状態で画面を切り替える
      home: const SplashScreen(),
    );
  }
}

// 💡 ログイン状態を見張って、表示する画面を振り分けるWidget
class AuthRoot extends StatelessWidget {
  const AuthRoot({super.key});

  @override
  Widget build(BuildContext context) {
    // StreamBuilder を使って、ログイン状態の変化をリアルタイムで監視する
    return StreamBuilder<User?>(
      // Firebaseのログイン状態が変化するたびにこのストリームが通知してくれる
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // データの通信中（起動直後など）は、とりあえず真っ暗な画面か読み込み中を出す
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
              body: Center(child: CircularProgressIndicator()));
        }

        // 💡 ログインしているユーザーデータがある場合
        if (snapshot.hasData) {
          debugPrint("--- ✅ ログイン済み：StartScreenへ ---");
          return const StartScreen(); // ログイン済みなら直接スタート画面へ！
        }

        // 💡 ログインしていない（データが空）場合
        debugPrint("--- 🔑 未ログイン：LoginScreenへ ---");
        return const LoginScreen(); // 未ログインならログイン画面へ
      },
    );
  }
}
