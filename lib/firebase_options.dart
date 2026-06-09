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
          'DefaultFirebaseOptions have not been configured for ios.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDNdhWATyvpPSy0580JgrQXxfWr3b8Dvs8',
    appId: '1:617505701722:web:eb1a2dc872ecc4d2ecbd63',
    messagingSenderId: '617505701722',
    projectId: 'aura-app-eabf1-61751',
    storageBucket: 'aura-app-eabf1-61751.firebasestorage.app',
    authDomain: 'aura-app-eabf1-61751.firebaseapp.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAxQNTR6bk0H9LRvBj5ONgefovMNm5bfbg',
    appId: '1:617505701722:android:278cad2e2382bc5decbd63',
    messagingSenderId: '617505701722',
    projectId: 'aura-app-eabf1-61751',
    storageBucket: 'aura-app-eabf1-61751.firebasestorage.app',
  );
}