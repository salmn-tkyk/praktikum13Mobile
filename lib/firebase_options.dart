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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for ios - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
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
    apiKey: 'AIzaSyBZxJCaphMuj8TGLz8zfyMsy8s0gHlvgPE',
    appId: '1:1027024856157:web:85d4e04d3f7e15b77a59b4',
    messagingSenderId: '1027024856157',
    projectId: 'fir-database-b6878',
    authDomain: 'fir-database-b6878.firebaseapp.com',
    storageBucket: 'fir-database-b6878.firebasestorage.app',
    measurementId: 'G-6RWH82484L',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDcclPpaJsFNpWzcWlcX8rcG-jM2P0gByQ',
    appId: '1:1027024856157:android:b9a1f6d978382e587a59b4',
    messagingSenderId: '1027024856157',
    projectId: 'fir-database-b6878',
    storageBucket: 'fir-database-b6878.firebasestorage.app',
  );
}
