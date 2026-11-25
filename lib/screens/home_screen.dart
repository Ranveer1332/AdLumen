import 'package:flutter/material.dart';
import '../models/ad_case.dart';
import '../theme/app_colors.dart';
import '../widgets/ad_lumen_bottom_nav.dart';
import '../widgets/greeting_section.dart';
import '../widgets/guided_investigation_card.dart';
import '../widgets/home_header.dart';
import '../widgets/new_user_guidance_card.dart';
import '../widgets/recent_case_card.dart';
import '../widgets/recent_cases_header.dart';

/// The AdLumen Home Screen.
/// Built step-by-step: Contains all 7 Home elements:
/// - Element 1: Top Header Bar
/// - Element 2: Greeting & Trust Banner
/// - Element 3: Hero Action Card (Guided Investigation)
/// - Element 4: Recent Cases Section Header
/// - Element 5: Recent Case Cards
/// - Element 6: "New to AdLumen?" Guidance & Safety Card
/// - Element 7: Two-Tab Bottom Navigation Bar
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sampleCases = AdCase.sampleCases;

    return Scaffold(
      backgroundColor: AppColors.surface,
      bottomNavigationBar: AdLumenBottomNav(
        currentIndex: 0,
        onTabSelected: (index) {
          // Tab selection callback (index 0 = Home, index 1 = History)
        },
      ),
      body: SafeArea(
        bottom: false,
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
                    const SizedBox(height: 12),

                    // Element 5: Recent Case Cards
                    ...sampleCases.map(
                      (c) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: RecentCaseCard(
                          adCase: c,
                          onActionTap: () {
                            // Clickable action button without navigation
                          },
                        ),
                      ),
                    ),

                    // Element 6: "New to AdLumen?" Guidance & Safety Card
                    const SizedBox(height: 8),
                    const NewUserGuidanceCard(),
                    const SizedBox(height: 16),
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
