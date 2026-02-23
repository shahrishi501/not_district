import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:frontend/constants/app_colors.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 80.0),
        child: Row(
          children: [
            // Mumbai Eats Logo Section
            Row(
              children: [
                const Icon(
                  LucideIcons.mapPin,
                  color: Colors.red,
                  size: 24,
                ),
                const SizedBox(width: 8),
                const Text(
                  'Mumbai Eats',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1F2937),
                  ),
                ),
              ],
            ),
            
            const Spacer(),
              
              
            InkWell(
              onTap: () {
                
              },
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(24)
                ),
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 20),
                child: Text("Get Started",style: TextStyle(color: Colors.white), ),
              ),
            )
            
            // Right Navigation Section
            // Padding(
            //   padding: const EdgeInsets.only(right: 24.0),
            //   child: Row(
            //     children: [                
            //       // Explore Button
            //       TextButton(
            //         onPressed: () {},
            //         style: TextButton.styleFrom(
            //           foregroundColor: const Color(0xFF6B7280),
              
            //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            //         ),
            //         child: Row(
            //           children: [
            //             Icon(Icons.search, size: 20),
            //             const SizedBox(width: 6),
            //             const Text(
            //               'Explore',
            //               style: TextStyle(
            //                 fontSize: 16,
            //                 fontWeight: FontWeight.w500,
            //               ),
            //             ),
            //           ],
            //         ),
            //       ),
            //       const SizedBox(width: 8),
                  
            //       // My Journal Button
            //       TextButton(
            //         onPressed: () {},
            //         style: TextButton.styleFrom(
            //           foregroundColor: const Color(0xFF6B7280),
            //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            //         ),
            //         child: Row(
            //           children: const [
            //             Icon(Icons.favorite_border, size: 20),
            //             SizedBox(width: 6),
            //             Text(
            //               'My Journal',
            //               style: TextStyle(
            //                 fontSize: 16,
            //                 fontWeight: FontWeight.w500,
            //               ),
            //             ),
            //           ],
            //         ),
            //       ),
            //       const SizedBox(width: 8),
                  
            //       // User Profile Button
            //       TextButton(
            //         onPressed: () {},
            //         style: TextButton.styleFrom(
            //           foregroundColor: const Color(0xFF6B7280),
            //           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            //         ),
            //         child: Row(
            //           children: const [
            //             Icon(Icons.person_outline, size: 20),
            //             SizedBox(width: 6),
            //             Text(
            //               'Rishi Shah',
            //               style: TextStyle(
            //                 fontSize: 16,
            //                 fontWeight: FontWeight.w500,
            //               ),
            //             ),
            //           ],
            //         ),
            //       ),
            //       const SizedBox(width: 8),
                  
            //       // Logout Icon
            //       IconButton(
            //         icon: const Icon(Icons.logout),
            //         color: const Color(0xFF6B7280),
            //         onPressed: () {},
            //         tooltip: 'Logout',
            //       ),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}