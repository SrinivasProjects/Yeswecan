import 'dart:async';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// A small banner that listens to Firestore network state and shows a warning
/// when Firestore is not reachable. This is a best-effort helper and should
/// not be used as a substitute for proper error handling at write/read sites.
class FirestoreNetworkBanner extends StatefulWidget {
  final Widget child;

  const FirestoreNetworkBanner({super.key, required this.child});

  @override
  State<FirestoreNetworkBanner> createState() => _FirestoreNetworkBannerState();
}

class _FirestoreNetworkBannerState extends State<FirestoreNetworkBanner> {
  bool _unreachable = false;
  StreamSubscription? _sub;

  @override
  void initState() {
    super.initState();
    // Basic approach: try a small read request periodically to detect network issues.
    _sub = Stream.periodic(const Duration(seconds: 10))
        .asyncMap((_) async {
          try {
            // A lightweight noop read: get a doc that probably doesn't exist.
            await FirebaseFirestore.instance
                .collection('__ping__')
                .doc('ping')
                .get();
            return false;
          } catch (e) {
            return true;
          }
        })
        .listen((isUnreachable) {
          if (!mounted) return;
          setState(() {
            _unreachable = isUnreachable;
          });
        });
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (_unreachable)
          Material(
            color: Colors.red.shade700,
            child: SafeArea(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 12,
                ),
                child: const Text(
                  'Firestore unreachable — network or emulator not running. Data saves may fail.',
                  style: TextStyle(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        Expanded(child: widget.child),
      ],
    );
  }
}
