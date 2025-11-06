import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDxnHMVAaWb6-qJ1hsG5n7QoSwqDt0np24',
    appId: '1:752231987827:web:1ff53d1c223e6fc7a58806',
    messagingSenderId: '752231987827',
    projectId: 'is381-2025-yannapat',
    authDomain: 'is381-2025-yannapat.firebaseapp.com',
    storageBucket: 'is381-2025-yannapat.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyD07Dz8GzB7axiYLr8C0-PUdDI3joOPSnE',
    appId: '1:752231987827:android:090c7cbf860b6a17a58806',
    messagingSenderId: '752231987827',
    projectId: 'is381-2025-yannapat',
    storageBucket: 'is381-2025-yannapat.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCHA91wdw2erw0DuIY7Pn4DCmoiS3nGxGc',
    appId: '1:752231987827:ios:e609928969eb0a31a58806',
    messagingSenderId: '752231987827',
    projectId: 'is381-2025-yannapat',
    storageBucket: 'is381-2025-yannapat.firebasestorage.app',
    iosBundleId: 'com.example.firstApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCHA91wdw2erw0DuIY7Pn4DCmoiS3nGxGc',
    appId: '1:752231987827:ios:e609928969eb0a31a58806',
    messagingSenderId: '752231987827',
    projectId: 'is381-2025-yannapat',
    storageBucket: 'is381-2025-yannapat.firebasestorage.app',
    iosBundleId: 'com.example.firstApp',
  );

}