# Yes We Can (yes_we_can_new)

This Flutter app collects registrations and uploads data to Firebase (Auth, Firestore, Storage). Project scaffolded with Flutter and integrated with Firebase.

Quick start

1. Install Flutter and Android Studio
2. Run `flutter pub get`
3. Make sure `android/app/google-services.json` and `lib/firebase_options.dart` are configured for your Firebase project
4. Run on device:

```bash
flutter run
```

Notes

- Keystores, `local.properties` and other secrets are excluded from source control via `.gitignore`.
- For local testing of Firebase Authentication, add test phone numbers in Firebase Console (Auth → Sign-in method → Phone → Phone numbers for testing).

If you plan to push to GitHub, make sure sensitive files (keystores, `local.properties`) are not committed.
