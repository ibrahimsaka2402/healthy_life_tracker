import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../main.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _age = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _height = TextEditingController();
  final _weight = TextEditingController();

  XFile? _avatar;
  final _picker = ImagePicker();

  Future<void> _pickAvatar() async {
    final XFile? file =
        await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (file != null) setState(() => _avatar = file);
  }

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('firstName', _firstName.text);
    await prefs.setString('lastName', _lastName.text);
    await prefs.setString('age', _age.text);
    await prefs.setString('email', _email.text);
    await prefs.setString('password', _password.text);
    await prefs.setString('height', _height.text);
    await prefs.setString('weight', _weight.text);
    if (_avatar != null) await prefs.setString('avatarPath', _avatar!.path);
    await prefs.setBool('isLoggedIn', true);

    if (!mounted) return;
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (_) => const MainShell()));
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _age.dispose();
    _email.dispose();
    _password.dispose();
    _height.dispose();
    _weight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFE29A), Color(0xFFFF7E6B)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: width > 700 ? 640 : width),
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                elevation: 12,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Center(
                            child: Text('Create account',
                                style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold))),
                        const SizedBox(height: 12),
                        Center(
                          child: GestureDetector(
                            onTap: _pickAvatar,
                            child: CircleAvatar(
                              radius: 44,
                              backgroundImage: _avatar == null
                                  ? null
                                  : FileImage(File(_avatar!.path)),
                              child: _avatar == null
                                  ? const Icon(Icons.add_a_photo,
                                      size: 36, color: Colors.white)
                                  : null,
                              backgroundColor: Colors.grey.shade400,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _firstName,
                                decoration: const InputDecoration(
                                    prefixIcon: Icon(Icons.person),
                                    labelText: 'First name'),
                                validator: (v) => (v == null || v.isEmpty)
                                    ? 'Required'
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: TextFormField(
                                controller: _lastName,
                                decoration: const InputDecoration(
                                    labelText: 'Last name'),
                                validator: (v) => (v == null || v.isEmpty)
                                    ? 'Required'
                                    : null,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                            controller: _age,
                            decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.cake), labelText: 'Age'),
                            keyboardType: TextInputType.number),
                        const SizedBox(height: 12),
                        TextFormField(
                            controller: _email,
                            decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.email),
                                labelText: 'Email'),
                            keyboardType: TextInputType.emailAddress,
                            validator: (v) =>
                                (v == null || v.isEmpty) ? 'Required' : null),
                        const SizedBox(height: 12),
                        TextFormField(
                            controller: _password,
                            decoration: const InputDecoration(
                                prefixIcon: Icon(Icons.lock),
                                labelText: 'Password'),
                            obscureText: true,
                            validator: (v) =>
                                (v == null || v.isEmpty) ? 'Required' : null),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                                child: TextFormField(
                                    controller: _height,
                                    decoration: const InputDecoration(
                                        labelText: 'Height (cm)'),
                                    keyboardType: TextInputType.number)),
                            const SizedBox(width: 12),
                            Expanded(
                                child: TextFormField(
                                    controller: _weight,
                                    decoration: const InputDecoration(
                                        labelText: 'Weight (kg)'),
                                    keyboardType: TextInputType.number)),
                          ],
                        ),
                        const SizedBox(height: 18),
                        FilledButton(
                          onPressed: _register,
                          style: FilledButton.styleFrom(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 14)),
                          child: const Text('Create account'),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('Already have an account? '),
                            TextButton(
                                onPressed: () => Navigator.of(context).pop(),
                                child: const Text('Login'))
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
