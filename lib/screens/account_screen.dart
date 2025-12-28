import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _age = TextEditingController();
  final _email = TextEditingController();
  final _height = TextEditingController();
  final _weight = TextEditingController();

  XFile? _avatar;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadStoredProfile();
    _loadFirebaseEmail();
  }

  void _loadFirebaseEmail() {
    final user = FirebaseAuth.instance.currentUser;
    if (user?.email != null) {
      _email.text = user!.email!;
    }
  }

  Future<void> _pickAvatar() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (!mounted) return;
    if (file != null) setState(() => _avatar = file);
  }

  Future<void> _saveProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('firstName', _firstName.text);
    await prefs.setString('lastName', _lastName.text);
    await prefs.setString('age', _age.text);
    await prefs.setString('email', _email.text);
    await prefs.setString('height', _height.text);
    await prefs.setString('weight', _weight.text);

    if (_avatar != null) {
      await prefs.setString('avatarPath', _avatar!.path);
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved (local)')),
    );

    // Ekrandaki isim anlık güncellensin diye
    setState(() {});
  }

  Future<void> _logout() async {
    await FirebaseAuth.instance.signOut();
    // ✅ AuthGate otomatik LoginScreen'e döndürecek.
  }

  Future<void> _loadStoredProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final fn = prefs.getString('firstName');
    final ln = prefs.getString('lastName');
    final age = prefs.getString('age');
    final email = prefs.getString('email');
    final height = prefs.getString('height');
    final weight = prefs.getString('weight');
    final avatarPath = prefs.getString('avatarPath');

    if (!mounted) return;
    setState(() {
      if (fn != null) _firstName.text = fn;
      if (ln != null) _lastName.text = ln;
      if (age != null) _age.text = age;
      if (email != null && _email.text.isEmpty)
        _email.text = email; // Firebase yoksa
      if (height != null) _height.text = height;
      if (weight != null) _weight.text = weight;
      if (avatarPath != null) _avatar = XFile(avatarPath);
    });
  }

  @override
  void dispose() {
    _firstName.dispose();
    _lastName.dispose();
    _age.dispose();
    _email.dispose();
    _height.dispose();
    _weight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = Colors.teal.shade300;

    final displayName =
        '${_firstName.text.isEmpty ? 'User' : _firstName.text} ${_lastName.text}'
            .trim();

    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        backgroundColor: themeColor,
        title: const Text('My Account'),
        actions: [
          IconButton(
            tooltip: 'Save profile',
            icon: const Icon(Icons.save),
            onPressed: _saveProfile,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickAvatar,
              child: CircleAvatar(
                radius: 48,
                backgroundColor: themeColor,
                backgroundImage:
                    _avatar == null ? null : FileImage(File(_avatar!.path)),
                child: _avatar == null
                    ? const Icon(Icons.person, size: 48, color: Colors.white)
                    : null,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              displayName,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: themeColor,
              ),
            ),
            const SizedBox(height: 24),

            _LabeledField(controller: _firstName, label: 'First Name'),
            _LabeledField(controller: _lastName, label: 'Last Name'),
            _LabeledField(
              controller: _age,
              label: 'Age',
              keyboardType: TextInputType.number,
            ),

            // Email Firebase'den geliyor - istersen editable yaparız
            _LabeledField(
              controller: _email,
              label: 'Email',
              keyboardType: TextInputType.emailAddress,
              enabled: false,
            ),

            _LabeledField(
              controller: _height,
              label: 'Height (cm)',
              keyboardType: TextInputType.number,
            ),
            _LabeledField(
              controller: _weight,
              label: 'Weight (kg)',
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 16),
            const Divider(),

            ListTile(
              leading: Icon(Icons.settings, color: themeColor),
              title: const Text('Settings'),
              subtitle: const Text('Notification, language, theme'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text('Log Out'),
              onTap: _logout,
            ),
          ],
        ),
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool obscureText;
  final TextInputType? keyboardType;
  final bool enabled;

  const _LabeledField({
    required this.controller,
    required this.label,
    this.obscureText = false,
    this.keyboardType,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        enabled: enabled,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }
}
