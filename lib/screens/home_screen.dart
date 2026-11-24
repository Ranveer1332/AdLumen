import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/greeting_section.dart';
import '../widgets/guided_investigation_card.dart';
import '../widgets/home_header.dart';
import '../widgets/recent_cases_header.dart';

/// The AdLumen Home Screen.
/// Built step-by-step: Currently contains:
/// - Element 1: Top Header Bar
/// - Element 2: Greeting & Trust Banner
/// - Element 3: Hero Action Card (Guided Investigation)
/// - Element 4: Recent Cases Section Header
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Element 1: Top Header Bar
            HomeHeader(
              onProfileTap: () {
                // Clickable profile button without navigation
              },
            ),

            // Scrollable main content area
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Element 2: Greeting & Trust Banner Section
                    const GreetingSection(userName: 'Sarah'),
                    const SizedBox(height: 20),

                    // Element 3: Hero Action Card (Guided Investigation)
                    GuidedInvestigationCard(
                      onStartDiagnosis: () {
                        // Clickable button without navigation
                      },
                    ),
                    const SizedBox(height: 24),

                    // Element 4: Recent Cases Section Header
                    RecentCasesHeader(
                      onViewAllTap: () {
                        // Clickable link without navigation
                      },
                    ),

                    // Space reserved for Element 5 (Recent Case Cards)
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
