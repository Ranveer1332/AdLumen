import 'package:flutter/material.dart';

import '../models/ad_case.dart';
import '../theme/app_colors.dart';
import '../widgets/ad_lumen_bottom_nav.dart';
import 'diagnosis_question_screen.dart';
import 'history_screen.dart';
import 'home_screen.dart';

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
