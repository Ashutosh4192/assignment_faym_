import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/repositories/signup_repository_impl.dart';
import '../provider/signup_provider.dart';
import 'manual_signup_screen.dart';
import 'user_details_screen.dart';

class SignupSelectionScreen extends StatelessWidget {
  const SignupSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<SignupProvider>();
    final repo = SignupRepositoryImpl();

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/signup-image.png',
              fit: BoxFit.cover,
            ),
          ),
          Column(
            children: [
              SizedBox(height: 50 + MediaQuery.of(context).padding.top),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (var text in [
                              'Your journey to',
                              'clarity & connection',
                              'with Faym starts',
                              'here...',
                            ])
                              Text(
                                text,
                                style: TextStyle(
                                  color: const Color(0xFF50221B),
                                  fontSize: 33,
                                  letterSpacing: 0,
                                  fontFamily: 'Recoleta',
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                    // const Icon(
                    //   Icons.person_add_alt_1_rounded,
                    //   size: 72,
                    //   color: Colors.deepPurple,
                    // ),
                    // const SizedBox(height: 16),
                    // const Text(
                    //   'Create your account',
                    //   textAlign: TextAlign.center,
                    //   style: TextStyle(
                    //     fontSize: 26,
                    //     fontWeight: FontWeight.bold,
                    //   ),
                    // ),
                    // const SizedBox(height: 8),
                    // const Text(
                    //   'Join Faym and complete your profile',
                    //   textAlign: TextAlign.center,
                    //   style: TextStyle(color: Colors.black54),
                    // ),
                    const SizedBox(height: 280),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.g_mobiledata),
                      label: const Text(
                        'Continue with Google',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () async {
                        final user = await repo.googleSignup();
                        provider.setUser(user);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const UserDetailsScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ManualSignupScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        'Sign up Manually',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
