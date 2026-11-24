import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/home_header.dart';

/// The AdLumen Home Screen.
/// Built step-by-step: Currently contains only Element 1 (The Top Header Bar).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Element 1: Top Header Bar (Logo, AdLumen, HOME, Profile avatar)
            HomeHeader(
              onProfileTap: () {
                // Clickable profile button
              },
            ),

            // Empty space for now — we will add the next element together!
            const Expanded(
              child: SizedBox(),
            ),
          ],
        ),
      ),
    );
  }
}
