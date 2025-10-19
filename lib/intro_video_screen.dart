import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'welcome_page.dart'; // Import WelcomePage

class IntroVideoScreen extends StatefulWidget {
  const IntroVideoScreen({super.key});

  @override
  State<IntroVideoScreen> createState() => IntroVideoScreenState();
}

class IntroVideoScreenState extends State<IntroVideoScreen> {
  VideoPlayerController? _controller;
  @override
  void initState() {
    super.initState();
    _initializeVideo();
  }

  Future<void> _initializeVideo() async {
    // create controller
    _controller = VideoPlayerController.asset('assets/videos/yesAni.mp4');
    try {
      // debug print
      // ignore: avoid_print
      print('Initializing intro video...');
      await _controller!.initialize();
      // Optionally loop or not
      _controller!.setLooping(false);

      if (!mounted) return;
      setState(() {}); // Update the UI once the video is loaded

      // Start playing the video
      _controller!.play();

      // Navigate to the Welcome Page after the video finishes
      _controller!.addListener(() {
        if (!mounted) return;
        final value = _controller!.value;
        if (value.isInitialized && value.position >= value.duration) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const WelcomePage()),
          );
        }
      });
    } catch (e, st) {
      // Log initialization errors for debugging
      // ignore: avoid_print
      print('Video initialization error: $e\n$st');
    }
  }

  @override
  void dispose() {
    // Dispose only if controller was created
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Colors.orange],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: AnimatedOpacity(
            opacity: (_controller?.value.isInitialized ?? false) ? 1.0 : 0.0,
            duration: const Duration(seconds: 1),
            child: AspectRatio(
              aspectRatio: (_controller?.value.aspectRatio) ?? 16 / 9,
              child: _controller != null && _controller!.value.isInitialized
                  ? VideoPlayer(_controller!)
                  : const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}
