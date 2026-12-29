import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../firebase_options.dart';
import '../models/user.dart';

class AuthException implements Exception {
  AuthException(this.message);

  final String message;

  @override
  String toString() => message;
}

class AuthService {
  AuthService({firebase.FirebaseAuth? auth})
    : _auth = auth ?? firebase.FirebaseAuth.instance;

  final firebase.FirebaseAuth _auth;
  Future<void>? _googleInit;

  bool get _usesGoogleSignInPackage =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  Future<void> _initGoogle() {
    return _googleInit ??= GoogleSignIn.instance.initialize(
      clientId: defaultTargetPlatform == TargetPlatform.android
          ? null
          : DefaultFirebaseOptions.currentPlatform.iosClientId,
    );
  }

  User? get currentUser {
    final user = _auth.currentUser;
    if (user == null) return null;
    final email = user.email ?? '';
    final name = user.displayName;
    return User(
      id: user.uid,
      name: name != null && name.isNotEmpty ? name : email.split('@').first,
      email: email,
    );
  }

  Future<({String userId, String idToken})> getSession() async {
    final user = _auth.currentUser;
    final idToken = await user?.getIdToken();
    if (user == null || idToken == null) {
      throw AuthException('Usuário não autenticado');
    }
    return (userId: user.uid, idToken: idToken);
  }

  Future<void> ready() => _auth.authStateChanges().first;

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;
      if (user != null && name.trim().isNotEmpty) {
        await user.updateDisplayName(name.trim());
        await user.reload();
      }
    } on firebase.FirebaseAuthException catch (e) {
      throw AuthException(_message(e));
    }
  }

  Future<void> login({required String email, required String password}) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on firebase.FirebaseAuthException catch (e) {
      throw AuthException(_message(e));
    }
  }

  Future<bool> loginWithGoogle() async {
    try {
      if (kIsWeb) {
        await _auth.signInWithPopup(firebase.GoogleAuthProvider());
        return true;
      }
      if (!_usesGoogleSignInPackage) {
        throw AuthException('Login com Google não disponível nesta plataforma');
      }
      await _initGoogle();
      final account = await GoogleSignIn.instance.authenticate();
      final credential = firebase.GoogleAuthProvider.credential(
        idToken: account.authentication.idToken,
      );
      await _auth.signInWithCredential(credential);
      return true;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) return false;
      throw AuthException('Não foi possível entrar com o Google');
    } on firebase.FirebaseAuthException catch (e) {
      if (e.code == 'popup-closed-by-user' ||
          e.code == 'cancelled-popup-request') {
        return false;
      }
      throw AuthException(_message(e));
    }
  }

  Future<void> logout() async {
    if (_usesGoogleSignInPackage) {
      await _initGoogle();
      await GoogleSignIn.instance.signOut();
    }
    await _auth.signOut();
  }

  String _message(firebase.FirebaseAuthException e) {
    switch (e.code) {
      case 'invalid-email':
        return 'E-mail inválido';
      case 'user-disabled':
        return 'Esta conta foi desativada';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'E-mail ou senha inválidos';
      case 'email-already-in-use':
        return 'Este e-mail já está cadastrado';
      case 'weak-password':
        return 'A senha deve ter pelo menos 6 caracteres';
      case 'too-many-requests':
        return 'Muitas tentativas. Tente novamente mais tarde';
      case 'network-request-failed':
        return 'Sem conexão com a internet';
      case 'operation-not-allowed':
        return 'Este método de login não está habilitado';
      case 'account-exists-with-different-credential':
        return 'Este e-mail já está cadastrado com outro método de login';
      default:
        return 'Não foi possível concluir. Tente novamente';
    }
  }
}
