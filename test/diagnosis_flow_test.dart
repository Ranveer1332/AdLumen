import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ad_lumen/screens/diagnosis_question_screen.dart';
import 'package:ad_lumen/screens/diagnosis_result_screen.dart';

void main() {
  testWidgets('Submitting DiagnosisQuestionScreen triggers BLoC and opens Screen 3',
      (WidgetTester tester) async {
    // Render Screen 2 directly
    await tester.pumpWidget(
      const MaterialApp(
        home: DiagnosisQuestionScreen(),
      ),
    );
    await tester.pumpAndSettle();

    // Verify initial screen elements
    expect(find.text('New Investigation'), findsOneWidget);
    expect(find.text('Analyze with AdLumen'), findsOneWidget);

    // Enter Campaign Name
    final campaignField = find.byType(TextFormField).at(0);
    await tester.enterText(campaignField, 'Summer Promo Campaign');

    // Select a quick symptom
    final symptomChip = find.text('Messages stopped coming');
    await tester.ensureVisible(symptomChip);
    await tester.tap(symptomChip);
    await tester.pumpAndSettle();

    // Scroll to the submit button and tap
    final submitButton = find.text('Analyze with AdLumen');
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);

    // Pump to process BLoC event and async repository call
    await tester.pumpAndSettle();

    // Verify Screen 3 (DiagnosisResultScreen) has opened with the result!
    expect(find.byType(DiagnosisResultScreen), findsOneWidget);
    expect(find.text('Investigation Results'), findsOneWidget);
    expect(find.text('Destination Messaging Drop-off'), findsOneWidget);
    expect(find.text('Save Test Plan to History'), findsOneWidget);

    // Tap "Save Test Plan to History"
    final saveButton = find.text('Save Test Plan to History');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    // Verify pop back to Screen 2
    expect(find.text('New Investigation'), findsOneWidget);
  });
}
