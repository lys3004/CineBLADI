// File: firebase_options.dart

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // 🌐 WEB CONFIG
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyCeTFwt9Q6TC3phtNQLI8aUnOAvcntuUxk",
    authDomain: "cinebladi.firebaseapp.com",
    projectId: "cinebladi",
    storageBucket: "cinebladi.firebasestorage.app",
    messagingSenderId: "1020033443154",
    appId: "1:1020033443154:web:fd981d90a50bcad3b0c68b",
    measurementId: "G-YB3lRZGR7E",
  );

  // 🤖 ANDROID CONFIG (extrait du google-services.json)
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyC9so9XeqCQuGhDx8swfjgvKdUCM8pFszE",
    appId: "1:1020033443154:android:2193eed7d38eef88b0c68b",
    messagingSenderId: "1020033443154",
    projectId: "cinebladi",
    storageBucket: "cinebladi.firebasestorage.app",
  );

  // 🍏 iOS (non utilisé mais obligatoire pour éviter les erreurs FlutterFire)
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: "",
    appId: "",
    messagingSenderId: "",
    projectId: "cinebladi",
    storageBucket: "cinebladi.firebasestorage.app",
  );

  static const FirebaseOptions macos = ios; // fallback
}
