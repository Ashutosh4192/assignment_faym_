import 'package:flutter/material.dart';
import 'package:flutter_swipe_button/flutter_swipe_button.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/user_entity.dart';
import '../provider/signup_provider.dart';
import '../widgets/signup_form.dart';
import 'user_details_screen.dart';

class ManualSignupScreen extends StatefulWidget {
  const ManualSignupScreen({super.key});

  @override
  State<ManualSignupScreen> createState() => _ManualSignupScreenState();
}

class _ManualSignupScreenState extends State<ManualSignupScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _fullName = TextEditingController();
  final TextEditingController _username = TextEditingController();
  final TextEditingController _instagram = TextEditingController();
  final TextEditingController _youtube = TextEditingController();

  DateTime? dob;
  String? gender;

  bool get isFormValid =>
      _formKey.currentState?.validate() == true &&
      dob != null &&
      gender != null;

  @override
  void dispose() {
    _fullName.dispose();
    _username.dispose();
    _instagram.dispose();
    _youtube.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SignupProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Signup',
          style: TextStyle(fontWeight: FontWeight.w700, fontFamily: 'Recoleta'),
        ),
      ),
      body: Container(
        constraints: const BoxConstraints.expand(), // 🔥 full screen
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFF7EFE5), Color(0xFFEEDFCC)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                /// 🔹 Extracted reusable form widget
                SignupForm(
                  formKey: _formKey,
                  fullNameController: _fullName,
                  usernameController: _username,
                  instagramController: _instagram,
                  youtubeController: _youtube,
                  dob: dob,
                  gender: gender,
                  onFormChanged: () => setState(() {}),
                  onDobTap: () async {
                    final picked = await showDatePicker(
                      context: context,
                      firstDate: DateTime(1950),
                      lastDate: DateTime.now(),
                      initialDate: DateTime(2005),
                    );
                    if (picked != null) {
                      setState(() => dob = picked);
                    }
                  },
                  onGenderChanged: (value) {
                    setState(() => gender = value);
                  },
                ),

                const SizedBox(height: 24),

                AnimatedOpacity(
                  opacity: isFormValid ? 1 : 0.6,
                  duration: const Duration(milliseconds: 300),
                  child: SwipeButton(
                    height: 56,
                    borderRadius: BorderRadius.circular(16),
                    activeThumbColor: Color(0xFF50221B),
                    activeTrackColor: Color(0xFF50221B).withOpacity(0.4),
                    enabled: isFormValid,
                    onSwipe: () {
                      final user = UserEntity(
                        fullName: _fullName.text.trim(),
                        username: _username.text.trim(),
                        dob: dob!,
                        gender: gender!,
                        instagram: _instagram.text.trim(),
                        youtube: _youtube.text.trim(),
                        signupType: 'Manual',
                      );

                      provider.setUser(user);

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const UserDetailsScreen(),
                        ),
                      );
                    },
                    child: Text(
                      'Swipe to complete signup',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
