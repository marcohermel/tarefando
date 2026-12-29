import 'package:firebase_auth/firebase_auth.dart' as firebase;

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

  /// Completes once Firebase has restored any persisted session.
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

  Future<void> logout() => _auth.signOut();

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
        return 'Login com e-mail e senha não está habilitado';
      default:
        return 'Não foi possível concluir. Tente novamente';
    }
  }
}
