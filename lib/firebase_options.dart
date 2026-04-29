// File generated from your google-services.json
// Project: krushimitra-884b7

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.windows:
        return windows;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDg70hNxpaEH2jxLCMQ39HoZahe8h89pEk',
    appId: '1:200983123088:android:81def59543f8d5dd8c7415',
    messagingSenderId: '200983123088',
    projectId: 'krushimitra-884b7',
    storageBucket: 'krushimitra-884b7.firebasestorage.app',
  );

  // Add your iOS app to Firebase console and update these values if needed.
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDg70hNxpaEH2jxLCMQ39HoZahe8h89pEk',
    appId: '1:200983123088:ios:0000000000000000',
    messagingSenderId: '200983123088',
    projectId: 'krushimitra-884b7',
    storageBucket: 'krushimitra-884b7.firebasestorage.app',
    iosBundleId: 'com.krushmitra.krushiMitra',
  );
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDg70hNxpaEH2jxLCMQ39HoZahe8h89pEk',
    appId: '1:200983123088:web:0000000000000000',
    messagingSenderId: '200983123088',
    projectId: 'krushimitra-884b7',
    authDomain: 'krushimitra-884b7.firebaseapp.com',
    storageBucket: 'krushimitra-884b7.firebasestorage.app',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDg70hNxpaEH2jxLCMQ39HoZahe8h89pEk',
    appId: '1:200983123088:web:0000000000000000',
    messagingSenderId: '200983123088',
    projectId: 'krushimitra-884b7',
    authDomain: 'krushimitra-884b7.firebaseapp.com',
    storageBucket: 'krushimitra-884b7.firebasestorage.app',
  );
}
