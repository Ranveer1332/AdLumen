import 'package:flutter/material.dart';
import '../models/ad_case.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../widgets/ad_lumen_bottom_nav.dart';
import '../widgets/greeting_section.dart';
import '../widgets/guided_investigation_card.dart';
import '../widgets/home_header.dart';
import '../widgets/new_user_help_card.dart';
import '../widgets/recent_case_card.dart';

/// The self-contained AdLumen Home screen.
/// Renders the complete visual UI matching the design reference.
/// Scrollable with clickable buttons without navigating to external screens.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final sampleCases = AdCase.sampleCases;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Fixed top brand bar with profile avatar button
            HomeHeader(
              onProfileTap: () {
                // Clickable button without navigation
              },
            ),

            // Scrollable main content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Greeting and trust banner
                    const GreetingSection(userName: 'Sarah'),
                    const SizedBox(height: 20),

                    // Primary Action: Guided Investigation Card
                    GuidedInvestigationCard(
                      onStartDiagnosis: () {
                        // Clickable button without navigation
                      },
                    ),
                    const SizedBox(height: 24),

                    // Recent Cases Section Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Expanded(
                          child: Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 6,
                            children: [
                              Text(
                                'Recent cases',
                                style: AppTypography.headlineSm.copyWith(
                                  color: AppColors.onSurface,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                '(Sample cases shown for preview)',
                                style: AppTypography.bodySm.copyWith(
                                  color: AppColors.metadataText,
                                ),
                              ),
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            // Clickable action without navigation
                          },
                          borderRadius: BorderRadius.circular(6),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 4,
                              vertical: 2,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'View all',
                                  style: AppTypography.labelMd.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 2),
                                const Icon(
                                  Icons.chevron_right_rounded,
                                  color: AppColors.primary,
                                  size: 16,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Recent Case Cards
                    ...sampleCases.map(
                      (c) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: RecentCaseCard(
                          adCase: c,
                          onActionTap: () {
                            // Clickable action without navigation
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // New user helper guidance card
                    const NewUserHelpCard(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AdLumenBottomNav(
        selectedIndex: _selectedTab,
        onTabSelected: (index) {
          setState(() {
            _selectedTab = index;
          });
        },
      ),
    );
  }
}
