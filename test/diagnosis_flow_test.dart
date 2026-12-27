import 'package:ad_lumen/main.dart';
import 'package:ad_lumen/screens/diagnosis_result_screen.dart';
import 'package:ad_lumen/screens/main_navigation_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'End-to-end flow: Screen 2 submits via DiagnosisBloc, opens Screen 3, and saves to HistoryBloc',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const AdLumenApp(home: MainNavigationScreen()),
      );
      await tester.pumpAndSettle();

      // Open Screen 2 from Home hero button
      final startButton = find.text('Start a Diagnosis');
      await tester.ensureVisible(startButton);
      await tester.tap(startButton);
      await tester.pumpAndSettle();

      expect(find.text('New Investigation'), findsOneWidget);

      // Verify the missing-comma bug fix on Instagram Feed chip
      expect(find.text('Instagram Feed'), findsOneWidget);
      expect(find.text('Facebook Feed'), findsOneWidget);

      // Fill out Campaign Name & Symptom
      await tester.enterText(
        find.byType(TextFormField).at(0),
        'Summer Promo Campaign',
      );
      final symptomChip = find.text('Messages stopped coming');
      await tester.ensureVisible(symptomChip);
      await tester.tap(symptomChip);
      await tester.pumpAndSettle();

      // Submit via DiagnosisBloc (falls back safely with no API key)
      final submitButton = find.text('Analyze with AdLumen');
      await tester.ensureVisible(submitButton);
      await tester.tap(submitButton);
      await tester.pumpAndSettle();

      // Verify Screen 3 opens with diagnosis
      expect(find.byType(DiagnosisResultScreen), findsOneWidget);
      expect(find.text('Destination Messaging Drop-off'), findsOneWidget);

      // Save Test Plan to HistoryBloc
      final saveButton = find.text('Save Test Plan to History');
      await tester.ensureVisible(saveButton);
      await tester.tap(saveButton);
      await tester.pumpAndSettle();

      // Pop Screen 2 back to Home and verify History updated to 5 cases
      await tester.tap(find.byIcon(Icons.arrow_back_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.text('History'));
      await tester.pumpAndSettle();

      expect(find.text('5 saved investigations'), findsOneWidget);
      expect(find.text('Summer Promo Campaign'), findsOneWidget);
    },
  );
}
