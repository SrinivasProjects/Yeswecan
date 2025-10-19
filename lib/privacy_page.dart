import 'package:flutter/material.dart';

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});

  final String _policy = '''Privacy Policy for Yes We Can

Effective date: October 15, 2025

This Privacy Policy explains how Yes We Can ("we," "our," or "us") collects, uses, discloses, and protects your personal information when you use our mobile application Yes We Can (the "App").
By using the App, you agree to the terms of this Privacy Policy. If you do not agree, please discontinue use of the App.

1. Controller / Contact Information

App Name: Yes We Can

Developer / Data Controller: Creative Concepts India

Contact Email: creativeconceptsindia365@gmail.com

Mailing Address: 2J9P+H3G, 3rd Cross Rd, Indra Nagar, Kammanahalli, Bengaluru, Karnataka 560084, India

2. Information We Collect
Account & Authentication Data

Phone number for OTP-based authentication, handled by Firebase Authentication.

Profile and Registration Data

Information you provide when registering, such as your full name, company name, role, about, address, mobile number, and other details depending on your registration type (Volunteer, Student, Medium Business, or Large Business).

Uploaded Documents & Media

ID cards, profile images, or documents you upload. These may be stored locally on your device or securely in Firebase Storage, if enabled.

Device & Usage Data

Device type, operating system version, app version, and usage logs.

Diagnostic data, crash reports, and analytics (if enabled) to improve app stability and user experience.

Local Storage

Preferences and small user details stored on your device (e.g., via SharedPreferences or similar tools).

Implicit Data

Metadata such as timestamps and submission times when you use certain features.

3. How We Use Personal Information

We process personal information to:

Provide authentication and secure access (via OTP).

Manage and review registrations and applications.

Display your profile and personalize your app experience.

Maintain security, detect misuse, and troubleshoot issues.

Comply with applicable laws and regulations.

Improve our services and user experience.

4. Legal Basis (for EU/EEA users)

If you are located in the European Union or European Economic Area, we process your personal data under the following legal bases:

Performance of a contract: to provide and operate the App.

Consent: for optional features (e.g., analytics, marketing).

Legal obligation: to comply with applicable laws.

Legitimate interests: to maintain, improve, and secure our App.

5. How We Share Information

We may share your information only as necessary:

Service Providers: We use trusted third-party providers, including Firebase and Google services, to operate our backend infrastructure. These providers process data strictly under our instructions and in compliance with this Privacy Policy.

Legal Requirements: We may disclose information if required by law, subpoena, or legal process.

No Sale: We do not sell or rent your personal data to any third party.

Third-party services used:

Firebase (Authentication, Cloud Firestore, Storage, Analytics, Crashlytics) — see Firebase Privacy & Security for details.

6. Data Retention

We retain registration and profile data until you request deletion or as long as required by law.

Upon a verified deletion request, we will remove your data from our active databases (Firestore and related systems).

Backups or logs may persist for limited periods due to technical requirements or legal obligations.

7. Security

We implement reasonable technical and organizational measures, including encryption (TLS) and Firebase’s built-in security controls, to protect your data against unauthorized access, disclosure, or loss.
However, no system is completely secure. In case of a data breach, we will notify affected users as required by applicable law.

8. Children’s Privacy

The App is not intended for children under 16 years of age (or the applicable age in your jurisdiction).
We do not knowingly collect personal data from children. If you believe that a child has provided us with personal information, please contact us immediately at creativeconceptsindia365@gmail.com so we can delete it.

9. International Data Transfers

Your data may be processed or stored in the United States or other regions where Firebase and its servers operate.
If you reside outside these regions, your information may be transferred internationally. Such transfers occur under contractual safeguards and data protection agreements consistent with applicable laws.

10. Your Rights

Depending on your jurisdiction, you may have the right to:

Access and obtain a copy of your data.

Request correction or deletion of your data.

Object to or restrict certain processing.

Withdraw consent (where processing is based on consent).

Request data portability.

To exercise these rights, contact us at creativeconceptsindia365@gmail.com.
We may require reasonable verification of your identity before processing your request.

11. Changes to This Policy

We may update this Privacy Policy from time to time.
When we do, we will update the “Effective Date” above and, where appropriate, notify users of significant changes through the App or by email.

12. How to Contact Us

For any questions or requests related to this Privacy Policy, please contact us:

Email: creativeconceptsindia365@gmail.com

Address: 2J9P+H3G, 3rd Cross Rd, Indra Nagar, Kammanahalli, Bengaluru, Karnataka 560084, India
''';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        backgroundColor: const Color(0xFFFFA500),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: SelectableText(_policy),
        ),
      ),
    );
  }
}
