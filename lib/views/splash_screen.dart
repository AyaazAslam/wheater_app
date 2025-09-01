import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _slideController;

  @override
  void initState() {
    super.initState();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1800),
      vsync: this,
    );

    _startAnimations();
  }

  void _startAnimations() async {
    // Start fade in animation
    _fadeController.forward();

    // Start scale animation after delay
    await Future.delayed(const Duration(milliseconds: 500));
    _scaleController.forward();

    // Start slide animation
    await Future.delayed(const Duration(milliseconds: 300));
    _slideController.forward();

    // Navigate to home screen after animations
    await Future.delayed(const Duration(milliseconds: 2500));
    if (mounted) {
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const HomeScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blue.shade400,
              Colors.blue.shade600,
              Colors.blue.shade800,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Logo/Icon
              Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.wb_sunny_rounded,
                      size: 60,
                      color: Colors.white,
                    ),
                  )
                  .animate(controller: _scaleController)
                  .scale(
                    begin: const Offset(0.5, 0.5),
                    end: const Offset(1.0, 1.0),
                    curve: Curves.elasticOut,
                  ),

              const SizedBox(height: 40),

              // App Name
              Text(
                    'Weather App',
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 2,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.3),
                          offset: const Offset(0, 2),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  )
                  .animate(controller: _fadeController)
                  .fadeIn(duration: const Duration(milliseconds: 1000))
                  .slideY(begin: 0.3, end: 0),

              const SizedBox(height: 10),

              // Tagline
              Text(
                    'Your Personal Weather Companion',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.9),
                      letterSpacing: 1,
                    ),
                  )
                  .animate(controller: _fadeController)
                  .fadeIn(
                    duration: const Duration(milliseconds: 1000),
                    delay: const Duration(milliseconds: 300),
                  )
                  .slideY(begin: 0.3, end: 0),

              const SizedBox(height: 60),

              // Animated weather icons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildWeatherIcon(Icons.cloud, 0),
                  _buildWeatherIcon(Icons.wb_sunny, 1),
                  _buildWeatherIcon(Icons.opacity, 2),
                  _buildWeatherIcon(Icons.air, 3),
                ],
              ),

              const SizedBox(height: 40),

              // Loading indicator
              SizedBox(
                    width: 40,
                    height: 40,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.white.withOpacity(0.8),
                      ),
                      strokeWidth: 3,
                    ),
                  )
                  .animate(controller: _slideController)
                  .slideY(begin: 0.5, end: 0)
                  .fadeIn(delay: const Duration(milliseconds: 500)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherIcon(IconData icon, int index) {
    return Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(icon, color: Colors.white, size: 24),
        )
        .animate(controller: _slideController)
        .slideY(begin: 0.5, end: 0, delay: Duration(milliseconds: 200 * index))
        .fadeIn(delay: Duration(milliseconds: 200 * index))
        .scale(
          begin: const Offset(0.5, 0.5),
          end: const Offset(1.0, 1.0),
          delay: Duration(milliseconds: 200 * index),
        );
  }
}
