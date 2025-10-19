import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

const _kPrivacyVersionLocal = 'v1';

class PrivacyConsentBar extends StatefulWidget {
  const PrivacyConsentBar({super.key});

  @override
  PrivacyConsentBarState createState() => PrivacyConsentBarState();
}

class PrivacyConsentBarState extends State<PrivacyConsentBar> {
  bool _accepted = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    // Intentionally start unchecked so the user must actively enable consent
    // each time they open a registration page. We still persist when the
    // user checks the box so back-end records are available, but we do not
    // auto-check from stored preferences.
    await Future.delayed(Duration.zero);
    if (!mounted) return;
    setState(() {
      _accepted = false;
      _loading = false;
    });
  }

  bool isAccepted() => _accepted;

  Future<bool> ensureAccepted(BuildContext context) async {
    if (_accepted) return true;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please accept the Privacy Policy to continue'),
      ),
    );
    return false;
  }

  Future<void> _setAccepted(bool val) async {
    setState(() {
      _accepted = val;
    });
    final prefs = await SharedPreferences.getInstance();
    if (val) {
      await prefs.setString('privacy_policy_version', _kPrivacyVersionLocal);
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid != null) {
        try {
          await FirebaseFirestore.instance
              .collection('user_consents')
              .doc(uid)
              .set({
                'policyVersion': _kPrivacyVersionLocal,
                'acceptedAt': FieldValue.serverTimestamp(),
              }, SetOptions(merge: true));
        } catch (_) {
          // ignore
        }
      }
    } else {
      await prefs.remove('privacy_policy_version');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const SizedBox.shrink();

    return SafeArea(
      child: Container(
        color: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Checkbox(
              value: _accepted,
              activeColor: const Color(0xFFFFA500),
              onChanged: (v) async {
                await _setAccepted(v ?? false);
              },
            ),
            Expanded(
              child: Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const Text('I agree to the '),
                  GestureDetector(
                    onTap: () async {
                      await Navigator.of(context).pushNamed('/privacy');
                    },
                    child: const Text(
                      'Privacy Policy',
                      style: TextStyle(
                        color: Color(0xFFFFA500),
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
