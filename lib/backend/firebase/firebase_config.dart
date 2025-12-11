import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDUHkxfkwmVHbIjMi2iatlER_u5QURwHJs",
            authDomain: "software-tsipgu.firebaseapp.com",
            projectId: "software-tsipgu",
            storageBucket: "software-tsipgu.firebasestorage.app",
            messagingSenderId: "713438069380",
            appId: "1:713438069380:web:1c3f75e967111b21bab8d1",
            measurementId: "G-DNXGZ4X37T"));
  } else {
    await Firebase.initializeApp();
  }
}
