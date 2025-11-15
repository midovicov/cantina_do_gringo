import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      // إعدادات الويب
      return const FirebaseOptions(
        apiKey: "AIzaSyCM3UfRmlI92_H6ZK4M2FHLkFtY-bpUgsM",
        authDomain: "cantina-do-gringo.firebaseapp.com",
        projectId: "cantina-do-gringo",
        storageBucket: "cantina-do-gringo.appspot.com",
        messagingSenderId: "800645059381",
        appId: "1:800645059381:web:734b31b16bb2b57aa6f27c",
        measurementId: "G-E7GJN0YZT4",
      );
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
      case TargetPlatform.iOS:
        return const FirebaseOptions(
          apiKey: "AIzaSyCM3UfRmlI92_H6ZK4M2FHLkFtY-bpUgsM",
          projectId: "cantina-do-gringo",
          messagingSenderId: "800645059381",
          appId: "1:800645059381:web:734b31b16bb2b57aa6f27c",
          storageBucket: "cantina-do-gringo.firebasestorage.app",
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }
}
