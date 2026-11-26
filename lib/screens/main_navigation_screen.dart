import 'package:flutter/material.dart';

import '../features/diagnosis/domain/entities/diagnosis_hypothesis.dart';
import '../models/ad_case.dart';
import '../theme/app_colors.dart';
import '../widgets/ad_lumen_bottom_nav.dart';
import 'add_test_results_screen.dart';
import 'diagnosis_question_screen.dart';
import 'diagnosis_result_screen.dart';
import 'history_screen.dart';
import 'home_screen.dart';
import 'test_comparison_screen.dart';

/// The Root Navigation Shell of AdLumen.
/// Hosts the bottom navigation bar and manages switching between
/// Tab 0 (Home) and Tab 1 (History) using an [IndexedStack].
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentTabIndex = 0;

  void _navigateToTab(int index) {
    setState(() {
      _currentTabIndex = index;
    });
  }

  void _handleCaseAction(AdCase adCase) {
    if (adCase.actionType == CaseActionType.continueDiagnosis) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const DiagnosisQuestionScreen(),
        ),
      );
    } else if (adCase.actionType == CaseActionType.viewTestPlan) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DiagnosisResultScreen(
            campaignName: adCase.title,
            platformsText: adCase.platform,
            hypothesis: const DiagnosisHypothesis(
              id: 'case-placement-test-plan',
              hypothesis: 'Feed vs. Reels Placement Inefficiency',
              confidence: 'High',
              observation:
                  'Your ad set runs across mixed placements. In Meta Ads, Reels and Feed users convert at drastically different rates. Combined placements dilute spend on lower-converting surfaces.',
              testPlan: 'Isolate Feed placement from Reels placement in duplicate ad sets',
              testDuration: '48 to 72 hours',
              recommendedBudget: '₹500 / day',
            ),
          ),
        ),
      );
    } else if (adCase.actionType == CaseActionType.addTestResults) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AddTestResultsScreen(adCase: adCase),
        ),
      );
    } else if (adCase.actionType == CaseActionType.viewTestResults) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const TestComparisonScreen(
            caseTitle: 'B2B Workshop Signups – Broad vs Lookalike',
            baselineSpend: 150.00,
            baselineConversions: 5,
            testSpend: 150.00,
            testConversions: 8,
            completionStatus: 'Ran full 48-72 hours',
          ),
        ),
      );
    } else {
      debugPrint('Tapped action: ${adCase.actionType} on case: ${adCase.title}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: IndexedStack(
        index: _currentTabIndex,
        children: [
          // Tab 0: Home Screen
          HomeScreen(
            onViewAllTap: () => _navigateToTab(1),
            onStartDiagnosis: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DiagnosisQuestionScreen(),
                ),
              );
            },
            onCaseActionTap: _handleCaseAction,
          ),

          // Tab 1: History Screen
          HistoryScreen(
            onCaseActionTap: _handleCaseAction,
          ),
        ],
      ),
      bottomNavigationBar: AdLumenBottomNav(
        currentIndex: _currentTabIndex,
        onTabSelected: _navigateToTab,
      ),
    );
  }
}
