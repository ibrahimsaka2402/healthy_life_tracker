import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../services/daily_progress_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _fullName = TextEditingController();
  final _weightKg = TextEditingController(); // ✅ kilo

  bool _loading = false;

  void _show(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  String _friendlyAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'Email zaten kayıtlı.';
      case 'invalid-email':
        return 'Email formatı yanlış.';
      case 'weak-password':
        return 'Zayıf şifre. Daha güçlü bir şifre dene.';
      case 'operation-not-allowed':
        return 'Email/Password auth kapalı olabilir (Firebase Console).';
      default:
        return e.message ?? 'Kayıt sırasında hata oluştu.';
    }
  }

  Future<void> _register() async {
    final email = _email.text.trim();
    final pass = _password.text;
    final fullName = _fullName.text.trim();
    final weight = double.tryParse(_weightKg.text.trim().replaceAll(',', '.'));

    if (email.isEmpty || pass.isEmpty) {
      _show('Email ve şifre boş olamaz.');
      return;
    }
    if (weight == null || weight <= 0) {
      _show('Kilo doğru değil. Örn: 75');
      return;
    }

    setState(() => _loading = true);
    try {
      // 1) Firebase Auth kullanıcı oluştur
      final cred = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: pass,
      );

      // 2) DisplayName (opsiyonel)
      await cred.user?.updateDisplayName(fullName);

      // 3) Firestore profile/main içine weightKg yaz
      final service = DailyProgressService();
      await service.setUserWeightKg(weight);

      if (!mounted) return;
      _show('Kayıt başarılı! Giriş ekranına dön.');
      Navigator.pop(context); // Login'e dön
    } on FirebaseAuthException catch (e) {
      _show(_friendlyAuthError(e));
    } catch (e) {
      _show('Beklenmeyen hata: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _fullName.dispose();
    _weightKg.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _fullName,
              decoration: const InputDecoration(labelText: 'Ad Soyad'),
            ),
            TextField(
              controller: _email,
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
            ),
            TextField(
              controller: _password,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            TextField(
              controller: _weightKg,
              decoration: const InputDecoration(labelText: 'Kilo (kg)'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loading ? null : _register,
              child: Text(_loading ? 'Creating...' : 'Create Account'),
            ),
          ],
        ),
      ),
    );
  }
}
