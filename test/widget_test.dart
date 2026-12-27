import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ad_lumen/main.dart';
import 'package:ad_lumen/screens/main_navigation_screen.dart';

void main() {
  testWidgets('AdLumen Home screen renders Elements 1 through 7',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const AdLumenApp(home: MainNavigationScreen()),
    );
    await tester.pumpAndSettle();

    // Verify Element 1: Header
    expect(find.text('AdLumen'), findsOneWidget);
    expect(find.text('HOME'), findsOneWidget);
    expect(find.text('S'), findsOneWidget);

    // Verify Element 2: Greeting & Trust Banner
    expect(find.text('Good morning, Sarah'), findsOneWidget);
    expect(find.text('Understand what changed in your ads.'), findsOneWidget);
    expect(
      find.text('Self-guided diagnostics • No automated ad changes'),
      findsOneWidget,
    );

    // Verify Element 3: Hero Action Card
    expect(find.text('GUIDED INVESTIGATION'), findsOneWidget);
    expect(
      find.text('Tell AdLumen what’s happening with your ads.'),
      findsOneWidget,
    );
    expect(find.text('Start a Diagnosis'), findsOneWidget);

    // Verify Element 4: Recent Cases Section Header
    expect(find.text('Recent cases'), findsOneWidget);
    expect(find.text('View all'), findsOneWidget);

    // Verify Element 5: Recent Case Cards
    expect(find.text('Messages dropped suddenly'), findsOneWidget);
    expect(find.text('Diagnosis in progress'), findsOneWidget);
    expect(find.text('Continue diagnosis'), findsOneWidget);

    expect(find.text('Placement test'), findsOneWidget);
    expect(find.text('Ready to run'), findsOneWidget);
    expect(find.text('View test plan'), findsOneWidget);

    // Verify Element 6: "New to AdLumen?" Guidance Card
    expect(find.text('New to AdLumen?'), findsOneWidget);
    expect(
      find.text('Your saved diagnoses will appear here once started.'),
      findsOneWidget,
    );
    expect(
      find.text(
        'AdLumen helps small business owners pinpoint causes without technical ad jargon.',
      ),
      findsOneWidget,
    );
    expect(
      find.text(
        'You receive clear, safe manual test steps you can implement yourself in Ads Manager at your own pace.',
      ),
      findsOneWidget,
    );

    // Verify Element 7: Two-Tab Bottom Navigation Bar
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.byIcon(Icons.home_rounded), findsOneWidget);
    expect(find.byIcon(Icons.history_rounded), findsOneWidget);

    // Verify tapping navigation tabs switches between Home and History
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('Diagnostic History'), findsOneWidget);
    expect(find.text('4 saved investigations'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Sarah'), findsOneWidget);

    // Verify case action buttons are clickable without errors
    final actionButton = find.text('Continue diagnosis');
    await tester.ensureVisible(actionButton);
    await tester.pumpAndSettle();
    await tester.tap(actionButton);
    await tester.pumpAndSettle();

    // Verify Screen 2 (Questionnaire) is pushed onto navigation stack
    expect(find.text('New Investigation'), findsOneWidget);
    expect(find.text('1. What is the name of this ad campaign?'), findsOneWidget);

    // Verify navigating back to Home
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Sarah'), findsOneWidget);

    // Verify "Start a Diagnosis" hero button also navigates to Screen 2
    final startDiagnosisButton = find.text('Start a Diagnosis');
    await tester.ensureVisible(startDiagnosisButton);
    await tester.pumpAndSettle();
    await tester.tap(startDiagnosisButton);
    await tester.pumpAndSettle();
    expect(find.text('New Investigation'), findsOneWidget);

    // Pop back to Home
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Sarah'), findsOneWidget);

    // Verify Case 2: "View test plan" button opens Screen 3 (Diagnosis Result)
    final viewTestPlanButton = find.text('View test plan');
    await tester.ensureVisible(viewTestPlanButton);
    await tester.pumpAndSettle();
    await tester.tap(viewTestPlanButton);
    await tester.pumpAndSettle();

    // Verify Screen 3 is displayed
    expect(find.text('Investigation Results'), findsOneWidget);
    expect(find.text('Recommended Manual Test Plan'), findsOneWidget);
    expect(find.text('Save Test Plan to History'), findsOneWidget);

    // Close Screen 3
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Sarah'), findsOneWidget);

    // Verify Case 3: "Add test results" button opens Screen 4 (Add Test Results Form)
    final addTestResultsButton = find.text('Add test results');
    await tester.ensureVisible(addTestResultsButton);
    await tester.pumpAndSettle();
    await tester.tap(addTestResultsButton);
    await tester.pumpAndSettle();

    // Verify Screen 4 is displayed
    expect(find.text('Record Test Outcome'), findsOneWidget);
    expect(find.text('1. Did the test run to completion?'), findsOneWidget);
    expect(find.text('Compare Outcomes & View Report'), findsOneWidget);

    // Tap "Compare Outcomes & View Report" to open Screen 5
    final compareButton = find.text('Compare Outcomes & View Report');
    await tester.ensureVisible(compareButton);
    await tester.pumpAndSettle();
    await tester.tap(compareButton);
    await tester.pumpAndSettle();

    // Verify Screen 5 (Comparison Report) is displayed with deterministic math
    expect(find.text('Test Outcome Report'), findsOneWidget);
    expect(find.text('Side-by-Side Performance'), findsOneWidget);

    // Close Screen 5 and return to Screen 4
    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Record Test Outcome'), findsOneWidget);

    // Pop Screen 4 back to Home
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Sarah'), findsOneWidget);
  });
}
