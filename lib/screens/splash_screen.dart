import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'login_screen.dart';
import 'main_nav_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _moveController;
  late Animation<double> _horizontalAnimation;

  @override
  void initState() {
    super.initState();

    /// Faster left-right animation
    _moveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _horizontalAnimation = Tween<double>(begin: -30, end: 30).animate(
      CurvedAnimation(parent: _moveController, curve: Curves.easeInOut),
    );

    _goNext();
  }

  Future<void> _goNext() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isLoggedIn = prefs.getBool("isLoggedIn") ?? false;

      /// Keep splash for 4 seconds
      await Future.delayed(const Duration(seconds: 4));

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) =>
              isLoggedIn ? const MainNavScreen() : const LoginScreen(),
        ),
      );
    } catch (e) {
      debugPrint("Splash error: $e");
    }
  }

  @override
  void dispose() {
    _moveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          /// Background image
          Image.asset(
            'lib/assets/images/loginscreen.jpg',
            fit: BoxFit.cover,
          ),

          /// Dark overlay
          Container(
            color: Colors.black.withOpacity(0.45),
          ),

          /// Main content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// App Name
                const Text(
                  "SnapTrip",
                  style: TextStyle(
                    fontSize: 46,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 2,
                    shadows: [
                      Shadow(
                        blurRadius: 12,
                        color: Colors.black54,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                /// Moving location icon
                AnimatedBuilder(
                  animation: _horizontalAnimation,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(_horizontalAnimation.value, 0),
                      child: child,
                    );
                  },
                  child: Image.asset(
                    'lib/assets/images/location.png',
                    height: 80,
                    width: 80,
                  ),
                ),

                const SizedBox(height: 18),

                const Text(
                  "The World. In a Snap.",
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white70,
                    letterSpacing: 0.4,
                  ),
                ),

                const SizedBox(height: 36),

                const SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}