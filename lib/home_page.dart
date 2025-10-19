import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/video_player.dart';
import 'volunteer_registration_page.dart';
import 'student_registration_page.dart';
import 'medium_business_registration_page.dart';
import 'large_business_registration_page.dart'; // Add this import
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _currentTab = 'Videos'; // Default tab
  VideoPlayerController? _videoController1;
  VideoPlayerController? _videoController2;
  VideoPlayerController? _videoController3;
  bool _hasProfile = false;

  @override
  void initState() {
    super.initState();
    _loadProfileFlag();

    // Initialize video controllers
    _videoController1 = VideoPlayerController.asset('assets/videos/video1.mp4')
      ..initialize().then((_) {
        if (!mounted) return;
        setState(() {}); // Update UI once video is loaded
      });

    _videoController2 = VideoPlayerController.asset('assets/videos/video2.mp4')
      ..initialize().then((_) {
        if (!mounted) return;
        setState(() {});
      });

    _videoController3 = VideoPlayerController.asset('assets/videos/video3.mp4')
      ..initialize().then((_) {
        if (!mounted) return;
        setState(() {});
      });

    // Load profile flag from SharedPreferences
    _loadProfileFlag();
  }

  Future<void> _loadProfileFlag() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final name = prefs.getString('profile_name');
      setState(() {
        _hasProfile = (name != null && name.isNotEmpty);
      });
    } catch (_) {
      setState(() => _hasProfile = false);
    }
  }

  @override
  void dispose() {
    // Dispose video controllers
    _videoController1?.dispose();
    _videoController2?.dispose();
    _videoController3?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFA500),
        title: const Text('Yes We Can', style: TextStyle(color: Colors.white)),
        actions: [
          if (_hasProfile)
            IconButton(
              icon: const Icon(Icons.person, color: Colors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfilePage()),
                );
              },
            ),
        ],
      ),
      // Gradient background
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Colors.orange],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 32),
            // Top Row: Logo (left) + Welcome (center)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  // Logo on the left
                  Image.asset(
                    'assets/images/yes.png',
                    width: 80,
                    height: 80,
                    fit: BoxFit.contain,
                  ),
                  const Spacer(),
                  // Welcome text in the center
                  const Text(
                    'Welcome',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(flex: 2), // Push Welcome to center
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Dynamic Content Area
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: _getContent(_currentTab),
              ),
            ),
            // Bottom Navigation Bar with labels
            Container(
              color: const Color(0xFFFFA500), // Orange background
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  // Videos Button
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.video_library,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            _currentTab = 'Videos'; // Update current tab
                          });
                        },
                      ),
                      const Text(
                        'Videos',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  // NGOs Button
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.people, color: Colors.white),
                        onPressed: () {
                          setState(() {
                            _currentTab = 'NGOs'; // Update current tab
                          });
                        },
                      ),
                      const Text(
                        'NGOs',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  // Registrations Button
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.app_registration,
                          color: Colors.white,
                        ),
                        onPressed: () {
                          setState(() {
                            _currentTab = 'Registrations'; // Update current tab
                          });
                        },
                      ),
                      const Text(
                        'Registrations',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Dynamic content based on the selected tab
  Widget _getContent(String tab) {
    switch (tab) {
      case 'Videos':
        return ListView(
          key: const ValueKey('Videos'),
          padding: const EdgeInsets.all(16.0),
          children: [
            _buildVideoPlayer(_videoController1),
            const SizedBox(height: 16),
            _buildVideoPlayer(_videoController2),
            const SizedBox(height: 16),
            _buildVideoPlayer(_videoController3),
          ],
        );
      case 'NGOs':
        return GridView.builder(
          key: const ValueKey('NGOs'),
          padding: const EdgeInsets.all(12.0),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Two items per row
            crossAxisSpacing: 12, // Spacing between columns
            mainAxisSpacing: 12, // Spacing between rows
            childAspectRatio: 1.0, // make tiles square
          ),
          itemCount: 6, // Number of items in the grid
          itemBuilder: (context, index) {
            final ngoImages = [
              'assets/images/auto.jpg',
              'assets/images/BSLA.jpg',
              'assets/images/Dr_Parrots_Logo.jpg',
              'assets/images/JMJ.png',
              'assets/images/TFT LOGO_1.jpg',
              'assets/images/jeva.png',
            ];

            // Ensure each grid tile is a square and the image fills it uniformly.
            return Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              clipBehavior: Clip.antiAlias,
              child: AspectRatio(
                aspectRatio: 1.0,
                child: Padding(
                  padding: const EdgeInsets.all(
                    16.0,
                  ), // Adjust padding as needed
                  child: Center(
                    child: Image.asset(
                      ngoImages[index],
                      fit: BoxFit
                          .contain, // Ensures the image fits inside the box
                    ),
                  ),
                ),
              ),
            );
          },
        );
      case 'Registrations':
        return ListView(
          key: const ValueKey('Registrations'),
          padding: const EdgeInsets.all(16.0),
          children: [
            _buildRegistrationCard(
              title: 'Volunteer Registration',
              description: 'Sign up to help and make a difference.',
              imagePath: 'assets/images/volunteer.png',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const VolunteerRegistrationPage(),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _buildRegistrationCard(
              title: 'Student Registration',
              description: 'Join programs tailored for students.',
              imagePath: 'assets/images/student.png',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const StudentRegistrationPage(),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _buildRegistrationCard(
              title: 'Medium Business',
              description: 'Partnership opportunities for growth.',
              imagePath: 'assets/images/medium_business.png',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const MediumBusinessRegistrationPage(),
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            _buildRegistrationCard(
              title: 'Large Business',
              description: 'Collaborate with us for greater impact.',
              imagePath: 'assets/images/large_business.png',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LargeBusinessRegistrationPage(),
                  ),
                );
              },
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  // Helper method to build video players
  Widget _buildVideoPlayer(VideoPlayerController? controller) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.black,
      ),
      padding: const EdgeInsets.all(8.0),
      child: (controller != null && controller.value.isInitialized)
          ? Column(
              children: [
                AspectRatio(
                  aspectRatio: controller.value.aspectRatio,
                  child: VideoPlayer(controller),
                ),
                VideoProgressIndicator(controller, allowScrubbing: true),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      controller.value.isPlaying
                          ? controller.pause()
                          : controller.play();
                    });
                  },
                  child: Text(controller.value.isPlaying ? 'Pause' : 'Play'),
                ),
              ],
            )
          : const Center(
              child: CircularProgressIndicator(color: Colors.orange),
            ),
    );
  }

  // Helper method to build registration cards
  Widget _buildRegistrationCard({
    required String title,
    required String description,
    required String imagePath,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.orange, // Same orange background as NGO cards
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              // Display actual image instead of placeholder icon
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha((0.3 * 255).round()),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    imagePath, // Use the actual image path
                    width: 80,
                    height: 80,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      // Fallback to icon if image fails to load
                      return const Icon(
                        Icons.image,
                        size: 40,
                        color: Colors.white,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Title
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              // Description
              Text(
                description,
                style: const TextStyle(fontSize: 14, color: Colors.white),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
