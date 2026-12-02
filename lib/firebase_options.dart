// GENERATED FILE - valores extraídos de android/app/google-services.json.
//
// Apenas a configuração Android foi fornecida no projeto original. Se for
// necessário rodar em iOS ou Web, instale a FlutterFire CLI e rode:
//   dart pub global activate flutterfire_cli
//   flutterfire configure
// Isso irá regenerar este arquivo com as configurações de todas as
// plataformas a partir do seu projeto Firebase "trichoscopapp".

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'Configuração Web não incluída. Rode `flutterfire configure` para gerá-la.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions não configurado para esta plataforma.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC7kEd_RjYnTGSmt4pM2QWQeJTbfwGT_k8',
    appId: '1:989084731011:android:795ad893bedfc87ee73db6',
    messagingSenderId: '989084731011',
    projectId: 'trichoscopapp',
    storageBucket: 'trichoscopapp.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBKwFU7zJDteVtv5KWGdXxAWpRCUDUr39E',
    appId: '1:989084731011:ios:12541c73ff2fe35ee73db6',
    messagingSenderId: '989084731011',
    projectId: 'trichoscopapp',
    databaseURL: 'https://trichoscopapp-default-rtdb.firebaseio.com',
    storageBucket: 'trichoscopapp.appspot.com',
    iosBundleId: 'com.caren.trichoscopapp',
  );
}
