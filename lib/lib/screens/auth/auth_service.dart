import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<void> login({
    required String email,
    required String password,
  }) async {
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> register({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    await cred.user?.updateDisplayName(fullName.trim());
  }

  Future<void> logout() async {
    await _auth.signOut();
  }

  String errorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'Kullanıcı yok';
      case 'wrong-password':
        return 'Şifre yanlış';
      case 'invalid-credential':
        return 'Email veya şifre yanlış';
      case 'email-already-in-use':
        return 'Email zaten kayıtlı';
      case 'weak-password':
        return 'Şifre çok zayıf (min 6 karakter)';
      case 'invalid-email':
        return 'Email formatı hatalı';
      case 'network-request-failed':
        return 'Ağ hatası: İnternet/VPN/Firewall kontrol et';
      default:
        return e.message ?? 'Bilinmeyen hata';
    }
  }
}
