import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'log.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyAaTd_mPuXe9rq4123_724vrqwuaZQA9zs",
        authDomain: "login-34d95.firebaseapp.com",
        projectId: "login-34d95",
        storageBucket: "login-34d95.appspot.com",
        messagingSenderId: "902735161563",
        appId: "1:902735161563:web:YOUR_WEB_APP_ID", // ambil dari Firebase
      ),
    );
  } else {
    await Firebase.initializeApp();
  }

  runApp(const MaterialApp(home: Log()));
}
