import 'package:flutter/material.dart';

void main() {
  runApp(const CardsAndAvatarsApp());
}

class CardsAndAvatarsApp extends StatelessWidget {
  const CardsAndAvatarsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cards & Circular Avatars',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String _localAvatarPath = 'assets/images/logo.png';
  static const String _networkAvatarUrl =
      'https://picsum.photos/id/1005/300/300';

  Widget _buildIconItem({
    required IconData icon,
    required String label,
    required Color iconColor,
    required Color textColor,
    double iconSize = 28,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: iconColor, size: iconSize),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: textColor,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      // Task 3: CircleAvatar in the AppBar using the same local asset image as Task 2.
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'Cards & Avatars',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: const Padding(
          padding: EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            backgroundImage: AssetImage(_localAvatarPath),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Task 2: Circular Avatars (Asset Image & Network Image)
            const Text(
              'Circular Avatars',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A237E),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              color: Colors.white,
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 16,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Local Asset CircleAvatar
                    Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.indigo, width: 2.5),
                          ),
                          child: const CircleAvatar(
                            radius: 46,
                            backgroundColor: Color(0xFFE8EAF6),
                            backgroundImage: AssetImage(_localAvatarPath),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Asset Image',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    // Network Image CircleAvatar
                    Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.teal, width: 2.5),
                          ),
                          child: CircleAvatar(
                            radius: 46,
                            backgroundColor: const Color(0xFFE0F2F1),
                            backgroundImage: const NetworkImage(
                              _networkAvatarUrl,
                            ),
                            onBackgroundImageError: (_, _) {},
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Network Image',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 28),

            // Task 1: Cards of Different Sizes, Color Schemes, and Multiple Icons
            const Text(
              'Sized & Styled Cards with Icons',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A237E),
              ),
            ),
            const SizedBox(height: 14),

            // Card 1: Compact Card — Warm Amber/Orange Color Scheme
            Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: 280,
                height: 135,
                child: Card(
                  color: const Color(0xFFFFF3E0),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: const BorderSide(color: Colors.deepOrange, width: 1.2),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Compact Quick Actions',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFBF360C),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildIconItem(
                              icon: Icons.flash_on,
                              label: 'Fast',
                              iconColor: Colors.deepOrange,
                              textColor: const Color(0xFF5D4037),
                              iconSize: 26,
                            ),
                            _buildIconItem(
                              icon: Icons.favorite,
                              label: 'Like',
                              iconColor: Colors.redAccent,
                              textColor: const Color(0xFF5D4037),
                              iconSize: 26,
                            ),
                            _buildIconItem(
                              icon: Icons.star,
                              label: 'Top',
                              iconColor: Colors.amber.shade800,
                              textColor: const Color(0xFF5D4037),
                              iconSize: 26,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Card 2: Medium Card — Deep Teal Color Scheme
            Align(
              alignment: Alignment.center,
              child: SizedBox(
                width: 360,
                height: 175,
                child: Card(
                  color: const Color(0xFF004D40),
                  elevation: 7,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Medium Media Controls',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildIconItem(
                              icon: Icons.music_note,
                              label: 'Audio',
                              iconColor: Colors.tealAccent,
                              textColor: Colors.white70,
                              iconSize: 32,
                            ),
                            _buildIconItem(
                              icon: Icons.videocam,
                              label: 'Video',
                              iconColor: Colors.cyanAccent,
                              textColor: Colors.white70,
                              iconSize: 32,
                            ),
                            _buildIconItem(
                              icon: Icons.photo_camera,
                              label: 'Camera',
                              iconColor: Colors.lightGreenAccent,
                              textColor: Colors.white70,
                              iconSize: 32,
                            ),
                            _buildIconItem(
                              icon: Icons.mic,
                              label: 'Mic',
                              iconColor: Colors.amberAccent,
                              textColor: Colors.white70,
                              iconSize: 32,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Card 3: Large Full-Width Card — Indigo Color Scheme
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 230),
              child: Card(
                color: const Color(0xFF1A237E),
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Large Dashboard Overview',
                            style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Full-width elevated card showcasing multiple distinct icons',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 24,
                        runSpacing: 16,
                        alignment: WrapAlignment.spaceEvenly,
                        children: [
                          _buildIconItem(
                            icon: Icons.cloud_done,
                            label: 'Cloud',
                            iconColor: Colors.lightBlueAccent,
                            textColor: Colors.white,
                            iconSize: 36,
                          ),
                          _buildIconItem(
                            icon: Icons.security,
                            label: 'Security',
                            iconColor: Colors.greenAccent,
                            textColor: Colors.white,
                            iconSize: 36,
                          ),
                          _buildIconItem(
                            icon: Icons.analytics,
                            label: 'Analytics',
                            iconColor: Colors.orangeAccent,
                            textColor: Colors.white,
                            iconSize: 36,
                          ),
                          _buildIconItem(
                            icon: Icons.notifications_active,
                            label: 'Alerts',
                            iconColor: Colors.pinkAccent,
                            textColor: Colors.white,
                            iconSize: 36,
                          ),
                          _buildIconItem(
                            icon: Icons.settings,
                            label: 'Settings',
                            iconColor: Colors.purpleAccent,
                            textColor: Colors.white,
                            iconSize: 36,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
