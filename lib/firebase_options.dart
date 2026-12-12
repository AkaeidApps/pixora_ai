import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Web Firebase values are public application identifiers, passed at build time.
/// Native platforms read their generated Google services files.
abstract final class PixoraFirebaseOptions {
  static FirebaseOptions? get currentPlatform {
    if (!kIsWeb) return null;

    const apiKey = String.fromEnvironment('FIREBASE_API_KEY');
    const appId = String.fromEnvironment('FIREBASE_APP_ID');
    const messagingSenderId = String.fromEnvironment(
      'FIREBASE_MESSAGING_SENDER_ID',
    );
    const projectId = String.fromEnvironment('FIREBASE_PROJECT_ID');
    const authDomain = String.fromEnvironment('FIREBASE_AUTH_DOMAIN');
    const storageBucket = String.fromEnvironment('FIREBASE_STORAGE_BUCKET');
    if ([
      apiKey,
      appId,
      messagingSenderId,
      projectId,
    ].any((value) => value.isEmpty)) {
      throw StateError(
        'Web Firebase options are missing. Configure the FIREBASE_* dart defines.',
      );
    }
    return FirebaseOptions(
      apiKey: apiKey,
      appId: appId,
      messagingSenderId: messagingSenderId,
      projectId: projectId,
      authDomain: authDomain.isEmpty ? null : authDomain,
      storageBucket: storageBucket.isEmpty ? null : storageBucket,
    );
  }
}
