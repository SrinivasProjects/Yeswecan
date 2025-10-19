import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'home_page.dart'; // Import HomePage
import 'profile_page.dart';
// privacy_utils is not used here anymore; consent is handled by the bottom bar
import 'privacy_consent_bar.dart';

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  String _verificationId = '';
  bool _isOtpSent = false;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final GlobalKey<PrivacyConsentBarState> _consentKey = GlobalKey();

  void _sendOtp() async {
    // Ensure the user has accepted the Privacy Policy via the bottom bar before proceeding
    final accepted = _consentKey.currentState?.isAccepted() ?? false;
    if (!accepted) {
      // show a brief snackbar and focus user to the bottom bar
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please accept the Privacy Policy to continue'),
        ),
      );
      return;
    }

    // Normalize input to E.164
    final raw = _mobileController.text.trim();
    var digits = raw.replaceAll(RegExp(r'\D'), ''); // remove non-digits
    if (digits.startsWith('0'))
      digits = digits.substring(1); // drop leading zero

    String phone;
    if (raw.startsWith('+')) {
      phone = raw; // assume already E.164
    } else if (digits.length == 10) {
      phone = '+91$digits'; // treat as local 10-digit Indian number
    } else if (digits.length == 12 && digits.startsWith('91')) {
      phone = '+$digits'; // already has country code without '+'
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid mobile number')),
      );
      return;
    }

    await _auth.verifyPhoneNumber(
      phoneNumber: phone,
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      },
      verificationFailed: (FirebaseAuthException e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Verification failed: ${e.message}')),
        );
      },
      codeSent: (String verificationId, int? resendToken) {
        setState(() {
          _verificationId = verificationId;
          _isOtpSent = true;
        });
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('OTP sent successfully!')));
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        _verificationId = verificationId;
      },
    );
  }

  void _verifyOtp() async {
    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId,
        smsCode: _otpController.text,
      );
      await _auth.signInWithCredential(credential);
      // After successful sign-in, navigate to ProfilePage for user details
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ProfilePage()),
      );
    } catch (e, stack) {
      // Log full error and stack trace to help locate source (plugin/native side)
      // ignore: avoid_print
      print('OTP verification error: $e');
      // ignore: avoid_print
      print('Stack trace:\n$stack');

      // Temporary fallback: some plugin/native implementations return a List
      // instead of the Pigeon object which causes the decode error above.
      // If Firebase reports a currentUser after sign-in, treat the sign-in
      // as successful and continue to the Profile page.
      try {
        if (e.toString().contains('List<Object') ||
            e.toString().contains('PigeonUserDetails')) {
          final user = _auth.currentUser;
          if (user != null) {
            if (!mounted) return;
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const ProfilePage()),
            );
            return;
          }
        }
      } catch (_) {
        // ignore errors during fallback check
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Invalid OTP: ${e.toString()}')));
    }
  }

  void _skipRegistration() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
  }

  Widget _logoWidget(String assetPath) {
    return SizedBox(
      width: 80,
      height: 80,
      child: Image.asset(
        assetPath,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          // Show a neutral placeholder instead of throwing
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: Colors.grey.shade200,
            ),
            child: const Center(
              child: Icon(
                Icons.image_not_supported,
                color: Colors.grey,
                size: 32,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // White background
      bottomNavigationBar: PrivacyConsentBar(key: _consentKey),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Skip Button (Top Right)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: _skipRegistration,
                          child: const Text(
                            'Skip',
                            style: TextStyle(
                              color: Color(0xFFFFA500), // Orange color
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Logos side by side (responsive, wraps when space is limited)
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 12,
                      runSpacing: 8,
                      children: [
                        _logoWidget('assets/images/yes.png'),
                        _logoWidget('assets/images/cc.png'),
                        _logoWidget('assets/images/freedom.jpg'),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Register Title
                    Text(
                      'Register',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: const Color(
                          0xFFFFA500,
                        ), // Orange color from logo
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Mobile Number Field
                    TextFormField(
                      controller: _mobileController,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: 'Mobile Number',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // OTP Field
                    if (_isOtpSent)
                      TextFormField(
                        controller: _otpController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'OTP',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    const SizedBox(height: 24),

                    // Send OTP Button
                    if (!_isOtpSent)
                      ElevatedButton(
                        onPressed: _sendOtp,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(
                            0xFFFFA500,
                          ), // Orange color
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                        ),
                        child: const Text(
                          'Send OTP',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),

                    // Verify OTP Button
                    if (_isOtpSent)
                      ElevatedButton(
                        onPressed: _verifyOtp,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(
                            0xFFFFA500,
                          ), // Orange color
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                        ),
                        child: const Text(
                          'Verify OTP',
                          style: TextStyle(color: Colors.white, fontSize: 16),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
