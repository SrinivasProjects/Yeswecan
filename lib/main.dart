import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart' show kDebugMode;
// If you have firebase_options.dart, import it:
import 'firebase_options.dart';

import 'splash_screen.dart'; // Import SplashScreen
import 'intro_video_screen.dart'; // Import IntroVideoScreen
import 'registration_page.dart'; // Import RegistrationPage
import 'welcome_page.dart'; // Import WelcomePage
import 'privacy_page.dart'; // Import PrivacyPage

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    // On hot-restart the default app may already be registered. Guard against duplicate init.
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions
            .currentPlatform, // Use this if you have firebase_options.dart
      );
    } else {
      // ignore: avoid_print
      print('Firebase already initialized, skipping initializeApp()');
    }

    // Optional: connect to local Firestore emulator when debugging.
    // Enable by passing a Dart define: --dart-define=USE_FIRESTORE_EMULATOR=true
    final useEmulator = const bool.fromEnvironment(
      'USE_FIRESTORE_EMULATOR',
      defaultValue: false,
    );
    if (kDebugMode && useEmulator) {
      // For Android emulator use host 10.0.2.2 and emulator port 8080 by default.
      const host = '10.0.2.2';
      const port = 8080;
      try {
        FirebaseFirestore.instance.useFirestoreEmulator(host, port);
        // ignore: avoid_print
        print('Firestore configured to use emulator at $host:$port');
      } catch (e) {
        // ignore: avoid_print
        print('Failed to configure Firestore emulator: $e');
      }
    }
  } on FirebaseException catch (e) {
    // If another part of the app/platform already registered the default app,
    // ignore the duplicate-app error and proceed. Log other FirebaseExceptions.
    if (e.code == 'duplicate-app') {
      // ignore: avoid_print
      print('Firebase already initialized (caught duplicate-app)');
    } else {
      // ignore: avoid_print
      print('Firebase.initializeApp() FirebaseException: $e');
    }
  } catch (e, st) {
    // ignore: avoid_print
    print('Firebase.initializeApp() error: $e\n$st');
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yes We Can',
      theme: ThemeData(primarySwatch: Colors.orange),
      initialRoute: '/splash',
      // No global network banner
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/intro_video': (context) => const IntroVideoScreen(),
        '/welcome': (context) => const WelcomePage(),
        '/registration': (context) => const RegistrationPage(),
        '/privacy': (context) => const PrivacyPage(),
      },
    );
  }
}
