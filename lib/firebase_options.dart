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
        return windows;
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
    apiKey: 'AIzaSyDTnlnAK_i3flH47rD9mJNC9fOKulW-akI',
    appId: '1:45848541305:web:f2404018f9371cfeaf3ca8',
    messagingSenderId: '45848541305',
    projectId: 'tarefando-88cc7',
    authDomain: 'tarefando-88cc7.firebaseapp.com',
    databaseURL: 'https://tarefando-88cc7-default-rtdb.firebaseio.com',
    storageBucket: 'tarefando-88cc7.firebasestorage.app',
    measurementId: 'G-PHPEDRB94Q',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyD0YJ7_C0h1RjI__CE4PgiCifA28w7vs0k',
    appId: '1:45848541305:android:582049f88e4eab95af3ca8',
    messagingSenderId: '45848541305',
    projectId: 'tarefando-88cc7',
    databaseURL: 'https://tarefando-88cc7-default-rtdb.firebaseio.com',
    storageBucket: 'tarefando-88cc7.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCUgoeMBCU9B-huHOxbHqu3T2GBSf3gR8U',
    appId: '1:45848541305:ios:25779b890231bacaaf3ca8',
    messagingSenderId: '45848541305',
    projectId: 'tarefando-88cc7',
    databaseURL: 'https://tarefando-88cc7-default-rtdb.firebaseio.com',
    storageBucket: 'tarefando-88cc7.firebasestorage.app',
    androidClientId: '45848541305-07u7bqpf0rm6fn5118srtmrn76u13rlv.apps.googleusercontent.com',
    iosClientId: '45848541305-gfdnc5sm39d7a6oujul4t6kfkhfde6l9.apps.googleusercontent.com',
    iosBundleId: 'com.example.tarefando',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyCUgoeMBCU9B-huHOxbHqu3T2GBSf3gR8U',
    appId: '1:45848541305:ios:25779b890231bacaaf3ca8',
    messagingSenderId: '45848541305',
    projectId: 'tarefando-88cc7',
    databaseURL: 'https://tarefando-88cc7-default-rtdb.firebaseio.com',
    storageBucket: 'tarefando-88cc7.firebasestorage.app',
    androidClientId: '45848541305-07u7bqpf0rm6fn5118srtmrn76u13rlv.apps.googleusercontent.com',
    iosClientId: '45848541305-gfdnc5sm39d7a6oujul4t6kfkhfde6l9.apps.googleusercontent.com',
    iosBundleId: 'com.example.tarefando',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDTnlnAK_i3flH47rD9mJNC9fOKulW-akI',
    appId: '1:45848541305:web:a91d32541504be76af3ca8',
    messagingSenderId: '45848541305',
    projectId: 'tarefando-88cc7',
    authDomain: 'tarefando-88cc7.firebaseapp.com',
    databaseURL: 'https://tarefando-88cc7-default-rtdb.firebaseio.com',
    storageBucket: 'tarefando-88cc7.firebasestorage.app',
    measurementId: 'G-SC21KKRY58',
  );
}
