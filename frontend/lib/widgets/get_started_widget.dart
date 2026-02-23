import 'package:flutter/material.dart';
import 'package:frontend/constants/app_colors.dart';

class GetStartedWidget extends StatelessWidget {
  const GetStartedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(60),
      decoration: BoxDecoration(
        color: AppColors.secondaryColor
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Ready to Start Your Food Adventure?", style: TextStyle(
            color: Colors.white,
            fontSize: 36,
            fontWeight: FontWeight.bold,
          ),),
          const SizedBox(height: 16),
          
          Text("Join Mumbai's growing community of food explorers", style: TextStyle(
            color: Colors.white70,
            fontSize: 18,
          ),),

          const SizedBox(height: 30),

          SizedBox(
            width: 250,
            child: ElevatedButton(
              onPressed: () {
                // Handle Get Started button press
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accentColor,
                foregroundColor: AppColors.secondaryColor,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Get Started',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
            
                  const SizedBox(width: 8),
            
                  const Icon(Icons.arrow_forward, size: 20,),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}