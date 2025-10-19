import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

const _kPrivacyVersion = 'v1';

Future<bool> ensurePrivacyAccepted(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();
  final acceptedVersion = prefs.getString('privacy_policy_version');
  if (acceptedVersion == _kPrivacyVersion) return true;
  // Loop so that if the user chooses to view the policy we navigate to it
  // and then re-show the consent dialog when they return.
  while (true) {
    final result = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text('Privacy & Data Use'),
        content: const Text(
          'We use your phone number to sign you in and the details you provide to process registrations. Please review our Privacy Policy.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop(false);
            },
            child: const Text('View Policy'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop(true);
            },
            child: const Text('Agree & Continue'),
          ),
        ],
      ),
    );

    if (result == true) {
      await prefs.setString('privacy_policy_version', _kPrivacyVersion);

      // Optionally record acceptance to Firestore if signed in
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid != null) {
        try {
          await FirebaseFirestore.instance
              .collection('user_consents')
              .doc(uid)
              .set({
                'policyVersion': _kPrivacyVersion,
                'acceptedAt': FieldValue.serverTimestamp(),
              }, SetOptions(merge: true));
        } catch (_) {
          // ignore errors; consent recorded locally is primary
        }
      }
      return true;
    }

    // If user chose to view policy (result == false), navigate to Privacy page
    // and then loop to show the dialog again when they return.
    if (result == false) {
      await Navigator.of(context).pushNamed('/privacy');
      // continue loop to re-show dialog
      continue;
    }

    // If dialog was dismissed unexpectedly, treat as not accepted.
    return false;
  }
}
