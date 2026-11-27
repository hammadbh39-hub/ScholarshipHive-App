
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'login_screen.dart';
import 'student_portal/student_portal_screen.dart';
import 'floating_buttons_controller.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreeTerms = false;
  bool _isGoogleLoading = false;
  bool _isCreatingAccount = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    FloatingButtonsRouteObserver.markRouteHidden(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // Open Student Portal after successful authentication.
  void _openStudentPortal(String studentName) {
    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => StudentPortalScreen(
          studentName: studentName,
        ),
      ),
          (route) => false,
    );
  }

  // Email and password signup.
  Future<void> _createAccount() async {
    if (_isCreatingAccount || _isGoogleLoading) return;

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      _showMessage('Please fill all required fields.');
      return;
    }

    if (password != confirmPassword) {
      _showMessage('Passwords do not match.');
      return;
    }

    if (password.length < 6) {
      _showMessage('Password must be at least 6 characters.');
      return;
    }

    if (!_agreeTerms) {
      _showMessage('Please accept Terms & Conditions.');
      return;
    }

    setState(() {
      _isCreatingAccount = true;
    });

    try {
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = userCredential.user;

      if (user == null) {
        throw Exception('Account was created, but user details are missing.');
      }

      await user.updateDisplayName(name);

      debugPrint('EMAIL SIGNUP SUCCESS: ${user.uid}');

      _openStudentPortal(name);
    } on FirebaseAuthException catch (e) {
      debugPrint('EMAIL SIGNUP ERROR CODE: ${e.code}');
      debugPrint('EMAIL SIGNUP ERROR MESSAGE: ${e.message}');

      if (!mounted) return;

      switch (e.code) {
        case 'email-already-in-use':
          _showMessage('This email is already registered. Please log in.');
          break;
        case 'invalid-email':
          _showMessage('Please enter a valid email address.');
          break;
        case 'weak-password':
          _showMessage('Please choose a stronger password.');
          break;
        case 'network-request-failed':
          _showMessage('Network error. Please check your internet.');
          break;
        default:
          _showMessage(e.message ?? 'Could not create your account.');
      }
    } catch (e, stackTrace) {
      debugPrint('EMAIL SIGNUP ERROR: $e');
      debugPrint('EMAIL SIGNUP STACK TRACE: $stackTrace');

      if (!mounted) return;
      _showMessage('Something went wrong: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isCreatingAccount = false;
        });
      }
    }
  }

  // Google signup/sign-in.
  Future<void> _signInWithGoogle() async {
    if (_isGoogleLoading || _isCreatingAccount) return;

    setState(() {
      _isGoogleLoading = true;
    });

    try {
      debugPrint('GOOGLE SIGN-IN: Starting...');

      final GoogleSignIn googleSignIn = GoogleSignIn.instance;

      await googleSignIn.initialize();

      debugPrint('GOOGLE SIGN-IN: Initialized successfully.');

      final GoogleSignInAccount googleUser =
      await googleSignIn.authenticate();

      debugPrint('GOOGLE SIGN-IN: Account selected.');

      final GoogleSignInAuthentication googleAuth =
          googleUser.authentication;

      final String? idToken = googleAuth.idToken;

      if (idToken == null) {
        throw Exception(
          'Google ID token is missing. Check Firebase configuration.',
        );
      }

      final OAuthCredential credential =
      GoogleAuthProvider.credential(
        idToken: idToken,
      );

      debugPrint('GOOGLE SIGN-IN: Authenticating with Firebase...');

      final UserCredential userCredential =
      await FirebaseAuth.instance.signInWithCredential(
        credential,
      );

      final User? user = userCredential.user;

      if (user == null) {
        throw Exception('Firebase did not return a user.');
      }

      debugPrint('GOOGLE SIGN-IN SUCCESS: ${user.uid}');

      final String studentName =
      user.displayName?.trim().isNotEmpty == true
          ? user.displayName!.trim()
          : (googleUser.displayName?.trim().isNotEmpty == true
          ? googleUser.displayName!.trim()
          : 'Student');

      _openStudentPortal(studentName);
    } on GoogleSignInException catch (e, stackTrace) {
      debugPrint('GOOGLE SIGN-IN ERROR CODE: ${e.code}');
      debugPrint('GOOGLE SIGN-IN ERROR DETAILS: $e');
      debugPrint('GOOGLE SIGN-IN STACK TRACE: $stackTrace');

      if (!mounted) return;

      _showMessage('Google sign-in failed: ${e.code}');
    } on FirebaseAuthException catch (e, stackTrace) {
      debugPrint('FIREBASE AUTH ERROR CODE: ${e.code}');
      debugPrint('FIREBASE AUTH ERROR MESSAGE: ${e.message}');
      debugPrint('FIREBASE AUTH STACK TRACE: $stackTrace');

      if (!mounted) return;

      _showMessage('Firebase error: ${e.message ?? e.code}');
    } catch (e, stackTrace) {
      debugPrint('GOOGLE/FIREBASE ERROR: $e');
      debugPrint('ERROR STACK TRACE: $stackTrace');

      if (!mounted) return;

      _showMessage('Google sign-in error: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isGoogleLoading = false;
        });
      }
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070711),
      body: Stack(
        children: [
          Positioned(
            top: -120,
            right: -100,
            child: _glowCircle(
              const Color(0xFF8B5CF6),
              280,
            ),
          ),
          Positioned(
            bottom: -130,
            left: -100,
            child: _glowCircle(
              const Color(0xFF06B6D4),
              280,
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 25,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Center(
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF8B5CF6),
                            Color(0xFF06B6D4),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF8B5CF6)
                                .withOpacity(0.45),
                            blurRadius: 30,
                            spreadRadius: 4,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.person_add_alt_1_rounded,
                        size: 34,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  const Center(
                    child: Text(
                      'Create Account',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Center(
                    child: Text(
                      'Create your ScholarshipHive account',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.55),
                        fontSize: 14,
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  _label('Full Name'),
                  const SizedBox(height: 8),

                  _glassTextField(
                    controller: _nameController,
                    hintText: 'Enter your full name',
                    icon: Icons.person_outline_rounded,
                  ),

                  const SizedBox(height: 18),

                  _label('Email Address'),
                  const SizedBox(height: 8),

                  _glassTextField(
                    controller: _emailController,
                    hintText: 'Enter your email',
                    icon: Icons.email_outlined,
                    keyboardType: TextInputType.emailAddress,
                  ),

                  const SizedBox(height: 18),

                  _label('Password'),
                  const SizedBox(height: 8),

                  _glassTextField(
                    controller: _passwordController,
                    hintText: 'Create a password',
                    icon: Icons.lock_outline_rounded,
                    obscureText: _obscurePassword,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: Colors.white54,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  _label('Confirm Password'),
                  const SizedBox(height: 8),

                  _glassTextField(
                    controller: _confirmPasswordController,
                    hintText: 'Confirm your password',
                    icon: Icons.lock_reset_rounded,
                    obscureText: _obscureConfirmPassword,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _obscureConfirmPassword =
                          !_obscureConfirmPassword;
                        });
                      },
                      icon: Icon(
                        _obscureConfirmPassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: Colors.white54,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: _agreeTerms,
                        activeColor: const Color(0xFF8B5CF6),
                        onChanged: (value) {
                          setState(() {
                            _agreeTerms = value ?? false;
                          });
                        },
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: RichText(
                            text: TextSpan(
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.55),
                                fontSize: 13,
                              ),
                              children: const [
                                TextSpan(
                                  text: 'I agree to the ',
                                ),
                                TextSpan(
                                  text: 'Terms & Conditions',
                                  style: TextStyle(
                                    color: Color(0xFF9F7AEA),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                TextSpan(
                                  text: ' and Privacy Policy.',
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed:
                      (_isCreatingAccount || _isGoogleLoading)
                          ? null
                          : _createAccount,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF8B5CF6),
                        foregroundColor: Colors.white,
                        elevation: 10,
                        shadowColor: const Color(0xFF8B5CF6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: _isCreatingAccount
                          ? const SizedBox(
                        width: 23,
                        height: 23,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                          : const Text(
                        'CREATE ACCOUNT',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Row(
                    children: [
                      Expanded(
                        child: Divider(
                          color: Colors.white.withOpacity(0.12),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                        ),
                        child: Text(
                          'OR',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.45),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Divider(
                          color: Colors.white.withOpacity(0.12),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 22),

                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: OutlinedButton.icon(
                      onPressed:
                      (_isGoogleLoading || _isCreatingAccount)
                          ? null
                          : _signInWithGoogle,
                      icon: _isGoogleLoading
                          ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                          : const Icon(
                        Icons.g_mobiledata_rounded,
                        size: 30,
                        color: Colors.white,
                      ),
                      label: Text(
                        _isGoogleLoading
                            ? 'Please wait...'
                            : 'Continue with Google',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: Colors.white.withOpacity(0.15),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),

                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account? ',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.55),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                settings: const RouteSettings(name: '/login'),
                                builder: (_) => const LoginScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            'Login',
                            style: TextStyle(
                              color: Color(0xFF9F7AEA),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _glassTextField({
    required TextEditingController controller,
    required String hintText,
    required IconData icon,
    bool obscureText = false,
    TextInputType? keyboardType,
    Widget? suffixIcon,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 10,
          sigmaY: 10,
        ),
        child: TextField(
          controller: controller,
          obscureText: obscureText,
          keyboardType: keyboardType,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white.withOpacity(0.06),
            hintText: hintText,
            hintStyle: TextStyle(
              color: Colors.white.withOpacity(0.35),
            ),
            prefixIcon: Icon(
              icon,
              color: const Color(0xFF9F7AEA),
            ),
            suffixIcon: suffixIcon,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(
                color: Colors.white.withOpacity(0.10),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(
                color: Color(0xFF8B5CF6),
                width: 1.5,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _glowCircle(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color.withOpacity(0.12),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.20),
            blurRadius: 100,
            spreadRadius: 30,
          ),
        ],
      ),
    );
  }
}
