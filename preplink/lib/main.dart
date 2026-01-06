import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:preplink/screens/spalsh_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyDZa067emW_QaAxP88EYiLkoZIv6WBbsJw",
      appId: "1:177508166275:android:c984729a4c51da4159c9b6",
      messagingSenderId: "177508166275", // Project Number
      projectId: "codecrafters-63c1b",
    ),
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Interview Experience",
      //  theme: ThemeData(primarySwatch: Colors.indigo),
      home: SplashScreen(),
    );
  }
}
