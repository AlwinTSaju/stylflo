import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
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
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - ''
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBdnFQto_RTUFObDGAdIgNo79FxpgFF37Q',
    appId: '1:760065978272:web:28ed654f5db20e50727ec5',
    messagingSenderId: '760065978272',
    projectId: 'stylflo',
    authDomain: 'stylflo.firebaseapp.com',
    databaseURL: 'https://stylflo-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'stylflo.firebasestorage.app',
    measurementId: 'G-NKFF8H7Q4W',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCkBK9CZW1pprw7CzjXsxyO2YVExXQjYtY',
    appId: '1:760065978272:android:7733c3dd506c05b4727ec5',
    messagingSenderId: '760065978272',
    projectId: 'stylflo',
    databaseURL: 'https://stylflo-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'stylflo.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBvdAzVc2RAfkb_xO16Lv-7WLix7yPlDr4',
    appId: '1:760065978272:ios:355d903ab58f7e83727ec5',
    messagingSenderId: '760065978272',
    projectId: 'stylflo',
    databaseURL: 'https://stylflo-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'stylflo.firebasestorage.app',
    iosBundleId: 'com.example.stylflo',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyBvdAzVc2RAfkb_xO16Lv-7WLix7yPlDr4',
    appId: '1:760065978272:ios:355d903ab58f7e83727ec5',
    messagingSenderId: '760065978272',
    projectId: 'stylflo',
    databaseURL: 'https://stylflo-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'stylflo.firebasestorage.app',
    iosBundleId: 'com.example.stylflo',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyBdnFQto_RTUFObDGAdIgNo79FxpgFF37Q',
    appId: '1:760065978272:web:0868476e3da03d4a727ec5',
    messagingSenderId: '760065978272',
    projectId: 'stylflo',
    authDomain: 'stylflo.firebaseapp.com',
    databaseURL: 'https://stylflo-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'stylflo.firebasestorage.app',
    measurementId: 'G-3FSXY914TC',
  );

}