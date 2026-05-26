import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not configured for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyARVbMKZBLJkKFFlXRJZs8C6UW3544MeAY",
    authDomain: "mdi-aplikasi-daerah.firebaseapp.com",
    projectId: "mdi-aplikasi-daerah",
    storageBucket: "mdi-aplikasi-daerah.firebasestorage.app",
    messagingSenderId: "483284333605",
    appId: "1:483284333605:web:9b0dde7f2138b141b57bcc",
    measurementId: "G-Y9V98HV05J",
  );

  // CONFIG ANDROID
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyARVbMKZBLJkKFFlXRJZs8C6UW3544MeAY",
    appId: "1:483284333605:android:abcd1234efgh",
    messagingSenderId: "483284333605",
    projectId: "mdi-aplikasi-daerah",
    storageBucket: "mdi-aplikasi-daerah.firebasestorage.app",
  );
}