import 'package:ad_lumen/screens/test_comparison_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('TestComparisonScreen CPA & Percentage Math', () {
    testWidgets('winning test computes exact CPAs and percentage reduction', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: TestComparisonScreen(
            caseTitle: 'Placement Split',
            baselineSpend: 5000,
            baselineConversions: 10,
            testSpend: 5000,
            testConversions: 18,
            completionStatus: 'Ran full 48-72 hours',
          ),
        ),
      );

      // ₹5000 / 10 = ₹500.00; ₹5000 / 18 = ₹277.78; reduction = 44.4%
      expect(find.text('₹500.00'), findsOneWidget);
      expect(find.text('₹277.78'), findsOneWidget);
      expect(
        find.text('Winning Test: CPA Reduced by 44.4%'),
        findsOneWidget,
      );
    });

    testWidgets('losing test shows inconclusive/higher CPA banner safely', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: TestComparisonScreen(
            caseTitle: 'Hook Test',
            baselineSpend: 5000,
            baselineConversions: 10,
            testSpend: 6000,
            testConversions: 10,
            completionStatus: 'Ran full 48-72 hours',
          ),
        ),
      );

      expect(find.text('₹500.00'), findsOneWidget);
      expect(find.text('₹600.00'), findsOneWidget);
      expect(find.text('Inconclusive / Higher CPA Detected'), findsOneWidget);
    });

    testWidgets('zero conversions does not divide by zero or crash', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: TestComparisonScreen(
            caseTitle: 'Zero Lead Test',
            baselineSpend: 1000,
            baselineConversions: 0,
            testSpend: 1000,
            testConversions: 0,
            completionStatus: 'Stopped early (high spend)',
          ),
        ),
      );

      expect(find.text('₹1000.00'), findsNWidgets(2));
      expect(find.text('Inconclusive / Higher CPA Detected'), findsOneWidget);
    });
  });
}
