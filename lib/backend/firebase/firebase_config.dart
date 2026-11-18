import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCatRdpiYT83pjGc6WhFm15u5tRrcjFiL0",
            authDomain: "hyrox-simulator-m48vyv.firebaseapp.com",
            projectId: "hyrox-simulator-m48vyv",
            storageBucket: "hyrox-simulator-m48vyv.firebasestorage.app",
            messagingSenderId: "161787865568",
            appId: "1:161787865568:web:222c0295c1a36c4c072385"));
  } else {
    await Firebase.initializeApp();
  }
}
