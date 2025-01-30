import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: const FirebaseOptions(
            apiKey: "AIzaSyA0jCt00MFTBRx1HzR4IITpFdVj4BskJDs",
            authDomain: "medtrack-9e98f.firebaseapp.com",
            projectId: "medtrack-9e98f",
            storageBucket: "medtrack-9e98f.firebasestorage.app",
            messagingSenderId: "1087954210569",
            appId: "1:1087954210569:web:626e973f0e77ca76490dd8"));
  } else {
    await Firebase.initializeApp();
  }
}
