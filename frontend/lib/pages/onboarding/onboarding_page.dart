import 'package:flutter/material.dart';
import 'package:frontend/constants/app_colors.dart';
import 'package:frontend/widgets/feature_widget.dart';
import 'package:frontend/widgets/footer_widget.dart';
import 'package:frontend/widgets/get_started_widget.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Scrollable content
          SingleChildScrollView(
            child: Column(
              children: [
                // Hero section with image
                SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: Stack(
                    children: [
                      // Full-screen background image
                      Positioned.fill(
                        child: Image.asset(
                          'assets/images/restaurant.jpeg',
                          fit: BoxFit.cover,
                        ),
                      ),
                      
                      // Dark overlay
                      Positioned.fill(
                        child: Container(
                          color: Colors.black.withOpacity(0.3),
                        ),
                      ),
                      
                      // Hero content
                      Column(
                        children: [
                          const SizedBox(height: 70), // Space for header
                          
                          Expanded(
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  // Main heading
                                  const Text(
                                    'Your Mumbai Food Journey',
                                    style: TextStyle(
                                      fontSize: 64,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      height: 1.2,
                                    ),
                                  ),
                                  
                                  // Subheading with yellow color
                                  const Text(
                                    'Mapped & Journaled',
                                    style: TextStyle(
                                      fontSize: 64,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFFFB800),
                                      height: 1.2,
                                    ),
                                  ),
                                  
                                  const SizedBox(height: 24),
                                  
                                  // Description
                                  const SizedBox(
                                    width: 800,
                                    child: Text(
                                      'Discover, save, and share Mumbai\'s best restaurants. Your personal food diary meets interactive maps meets social discovery.',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                        height: 1.6,
                                      ),
                                    ),
                                  ),
                                  
                                  const SizedBox(height: 40),
                                  
                                  // Start Exploring button
                                  ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primaryColor,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 40,
                                        vertical: 20,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      elevation: 0,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Text(
                                          'Start Exploring',
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        const Icon(Icons.arrow_forward, size: 20),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Features section
                const FeaturesWidget(),

                const GetStartedWidget(),
              ],
            ),
          ),
          
          // Fixed header at the top
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: FooterWidget(),
          ),
        ],
      ),
    );
  }
}