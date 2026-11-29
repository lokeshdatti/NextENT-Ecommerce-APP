// lib/screens/profile_screen.dart
// Profile screen – user fills in personal info saved to SharedPreferences.
// This info is used to pre-fill the checkout delivery form.

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/app_colors.dart';
import '../utils/app_constants.dart';

// Keys used to persist profile data
const _kName    = 'profile_name';
const _kPhone   = 'profile_phone';
const _kAddress = 'profile_address';
const _kEmail   = 'profile_email';

/// Static helpers so other screens can read profile info synchronously.
class ProfileData {
  static String name    = '';
  static String phone   = '';
  static String address = '';
  static String email   = '';

  static Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    name    = p.getString(_kName)    ?? '';
    phone   = p.getString(_kPhone)   ?? '';
    address = p.getString(_kAddress) ?? '';
    email   = p.getString(_kEmail)   ?? '';
  }

  static Future<void> save({
    required String name,
    required String phone,
    required String address,
    required String email,
  }) async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_kName,    name);
    await p.setString(_kPhone,   phone);
    await p.setString(_kAddress, address);
    await p.setString(_kEmail,   email);
    ProfileData.name    = name;
    ProfileData.phone   = phone;
    ProfileData.address = address;
    ProfileData.email   = email;
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey    = GlobalKey<FormState>();
  final _nameCtrl   = TextEditingController();
  final _phoneCtrl  = TextEditingController();
  final _emailCtrl  = TextEditingController();
  final _addrCtrl   = TextEditingController();

  bool _saving = false;
  bool _saved  = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    await ProfileData.load();
    if (!mounted) return;
    setState(() {
      _nameCtrl.text  = ProfileData.name;
      _phoneCtrl.text = ProfileData.phone;
      _emailCtrl.text = ProfileData.email;
      _addrCtrl.text  = ProfileData.address;
    });
  }

  Future<void> _saveProfile() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() { _saving = true; _saved = false; });
    await ProfileData.save(
      name:    _nameCtrl.text.trim(),
      phone:   _phoneCtrl.text.trim(),
      address: _addrCtrl.text.trim(),
      email:   _emailCtrl.text.trim(),
    );
    if (!mounted) return;
    setState(() { _saving = false; _saved = true; });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('✅ Profile saved! Orders will use this address.'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _emailCtrl.dispose();
    _addrCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Profile'),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Header banner ──────────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary, AppColors.primaryDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(children: [
                Container(
                  width: 90, height: 90,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.person_rounded,
                      color: Colors.white, size: 50),
                ),
                const SizedBox(height: 14),
                Text(
                  _nameCtrl.text.isEmpty ? 'Your Profile' : _nameCtrl.text,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  _phoneCtrl.text.isEmpty
                      ? 'Fill in your details below'
                      : _phoneCtrl.text,
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.75), fontSize: 13),
                ),
              ]),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    // notice card
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.info.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.info.withOpacity(0.3)),
                      ),
                      child: Row(children: const [
                        Icon(Icons.info_outline_rounded,
                            color: AppColors.info, size: 18),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Your saved info will auto-fill the delivery form at checkout.',
                            style: TextStyle(
                                fontSize: 12, color: AppColors.info),
                          ),
                        ),
                      ]),
                    ),
                    const SizedBox(height: 20),

                    _sectionHeader('Personal Information'),
                    _ProfileField(
                      controller: _nameCtrl,
                      label: 'Full Name',
                      hint: 'e.g. Rahul Sharma',
                      icon: Icons.person_rounded,
                      keyboardType: TextInputType.name,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Name is required' : null,
                    ),
                    const SizedBox(height: 12),
                    _ProfileField(
                      controller: _phoneCtrl,
                      label: 'Phone Number',
                      hint: 'e.g. 9876543210',
                      icon: Icons.phone_rounded,
                      keyboardType: TextInputType.phone,
                      maxLength: 10,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return 'Phone required';
                        if (v.trim().length < 10) return 'Enter valid 10-digit number';
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    _ProfileField(
                      controller: _emailCtrl,
                      label: 'Email (optional)',
                      hint: 'e.g. rahul@email.com',
                      icon: Icons.email_rounded,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 20),

                    _sectionHeader('Delivery Address'),
                    _ProfileField(
                      controller: _addrCtrl,
                      label: 'Full Delivery Address',
                      hint: 'Flat/House No, Street, Area, City, PIN Code',
                      icon: Icons.location_on_rounded,
                      keyboardType: TextInputType.streetAddress,
                      maxLines: 3,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Address is required' : null,
                    ),
                    const SizedBox(height: 24),

                    // Save button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: _saving ? null : _saveProfile,
                        icon: _saving
                            ? const SizedBox(
                                width: 18, height: 18,
                                child: CircularProgressIndicator(
                                    color: Colors.white, strokeWidth: 2))
                            : Icon(_saved
                                ? Icons.check_circle_rounded
                                : Icons.save_rounded),
                        label: Text(
                          _saving ? 'Saving…'
                              : _saved ? 'Saved!'
                              : 'Save Profile',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w700),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _saved
                              ? AppColors.success : AppColors.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    // App info
                    _sectionHeader('App Information'),
                    _InfoTile(icon: Icons.shopping_bag_rounded,
                        label: 'Application', value: AppConstants.appName),
                    _InfoTile(icon: Icons.info_outline_rounded,
                        label: 'Version', value: AppConstants.appVersion),
                    const SizedBox(height: 20),

                    Center(child: Text(
                      '© 2024 ${AppConstants.appName} · v${AppConstants.appVersion}',
                      style: const TextStyle(fontSize: 12, color: AppColors.textHint),
                    )),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Text(title,
      style: const TextStyle(
          fontSize: 13, fontWeight: FontWeight.w700,
          color: AppColors.primary, letterSpacing: 0.8)),
  );
}

// ── Reusable profile text field ────────────────────────────────────────────

class _ProfileField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType keyboardType;
  final int maxLines;
  final int? maxLength;
  final String? Function(String?)? validator;

  const _ProfileField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    required this.keyboardType,
    this.maxLines = 1,
    this.maxLength,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      maxLength: maxLength,
      validator: validator,
      style: const TextStyle(fontSize: 14, color: AppColors.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 13, color: AppColors.textHint),
        prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
        filled: true,
        fillColor: AppColors.cardBackground,
        counterText: '',
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.border)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.border)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primary, width: 2)),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.error)),
      ),
    );
  }
}

// ── Simple read-only info tile ─────────────────────────────────────────────

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: AppColors.shadow,
            blurRadius: 4, offset: const Offset(0, 1))],
      ),
      child: Row(children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(
              color: AppColors.primaryLight.withOpacity(0.3),
              borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, color: AppColors.primary, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 11,
                color: AppColors.textHint, fontWeight: FontWeight.w500)),
            const SizedBox(height: 2),
            Text(value, style: const TextStyle(fontSize: 13,
                color: AppColors.textPrimary, fontWeight: FontWeight.w500)),
          ],
        )),
      ]),
    );
  }
}
