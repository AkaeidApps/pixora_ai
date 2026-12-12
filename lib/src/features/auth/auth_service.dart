import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../navigation/app_controller.dart';

class AuthService extends GetxService {
  AuthService({required this.firebaseReady, required this.auth});

  final bool firebaseReady;
  final FirebaseAuth? auth;
  String? lastError;

  bool get isConfigured => firebaseReady && auth != null;

  Future<bool> signIn(String email, String password) async {
    if (!isConfigured) return _unavailable();
    try {
      final credential = await auth!.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      _enter(credential.user, guest: false);
      return true;
    } on FirebaseAuthException catch (error) {
      lastError = _messageFor(error.code);
      return false;
    } catch (_) {
      lastError = 'Unable to sign in right now. Please try again.';
      return false;
    }
  }

  Future<bool> createAccount(String name, String email, String password) async {
    if (!isConfigured) return _unavailable();
    try {
      final credential = await auth!.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      await credential.user?.updateDisplayName(name.trim());
      _enter(credential.user, guest: false, name: name.trim());
      return true;
    } on FirebaseAuthException catch (error) {
      lastError = _messageFor(error.code);
      return false;
    } catch (_) {
      lastError = 'Unable to create your account right now. Please try again.';
      return false;
    }
  }

  Future<bool> signInWithGoogle() async {
    if (!isConfigured) return _unavailable();
    try {
      if (kIsWeb) {
        final credential = await auth!.signInWithPopup(GoogleAuthProvider());
        _enter(credential.user, guest: false);
        return true;
      }
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return false;
      final tokens = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: tokens.accessToken,
        idToken: tokens.idToken,
      );
      final result = await auth!.signInWithCredential(credential);
      _enter(result.user, guest: false);
      return true;
    } on FirebaseAuthException catch (error) {
      lastError = _messageFor(error.code);
      return false;
    } catch (_) {
      lastError = 'Google sign in is unavailable right now. Please try again.';
      return false;
    }
  }

  Future<bool> resetPassword(String email) async {
    if (!isConfigured) return _unavailable();
    try {
      await auth!.sendPasswordResetEmail(email: email.trim());
      return true;
    } on FirebaseAuthException catch (error) {
      lastError = _messageFor(error.code);
      return false;
    } catch (_) {
      lastError = 'Unable to send a reset link right now. Please try again.';
      return false;
    }
  }

  Future<void> signOut() async {
    if (isConfigured) await auth!.signOut();
    Get.find<AppController>().setUser(name: 'Creator', guest: true);
  }

  void continueAsGuest() =>
      Get.find<AppController>().setUser(name: 'Guest creator', guest: true);

  bool _unavailable() {
    lastError = 'Firebase is not configured yet. Add your platform Firebase configuration to enable account access.';
    return false;
  }

  void _enter(User? user, {required bool guest, String? name}) {
    Get.find<AppController>().setUser(
      name:
          name ??
          user?.displayName ??
          user?.email?.split('@').first ??
          'Creator',
      guest: guest,
    );
  }

  String _messageFor(String code) => switch (code) {
    'invalid-email' => 'Enter a valid email address.',
    'user-not-found' ||
    'wrong-password' ||
    'invalid-credential' => 'Email or password is incorrect.',
    'email-already-in-use' => 'An account already exists for this email.',
    'weak-password' => 'Choose a stronger password (at least 6 characters).',
    'too-many-requests' =>
      'Too many attempts. Please wait a moment and try again.',
    'network-request-failed' => 'Check your internet connection and try again.',
    _ => 'Authentication failed. Please try again.',
  };
}
