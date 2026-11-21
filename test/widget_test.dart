import 'package:flutter_test/flutter_test.dart';
import 'package:ad_lumen/main.dart';

void main() {
  testWidgets('AdLumen Home screen renders all core UI elements',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AdLumenApp());
    await tester.pumpAndSettle();

    // Verify Brand Header
    expect(find.text('AdLumen'), findsOneWidget);
    expect(find.text('HOME'), findsOneWidget);

    // Verify Greeting & Subtitle
    expect(find.text('Good morning, Sarah'), findsOneWidget);
    expect(find.text('Understand what changed in your ads.'), findsOneWidget);

    // Verify Trust banner
    expect(
      find.text('Self-guided diagnostics • No automated ad changes'),
      findsOneWidget,
    );

    // Verify Guided Investigation card & button
    expect(
      find.text('Tell AdLumen what’s happening with your ads.'),
      findsOneWidget,
    );
    expect(find.text('Start a Diagnosis'), findsOneWidget);

    // Verify Sample Cases
    expect(find.text('Recent cases'), findsOneWidget);
    expect(find.text('(Sample cases shown for preview)'), findsOneWidget);
    expect(find.text('Messages dropped suddenly'), findsOneWidget);
    expect(find.text('Placement test'), findsOneWidget);

    // Verify Bottom Navigation has exactly Home and History
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Insights'), findsNothing);
  });

  testWidgets('Home screen buttons are clickable without navigating away',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AdLumenApp());
    await tester.pumpAndSettle();

    // Tap "Start a Diagnosis" button - should remain on Home screen
    await tester.tap(find.text('Start a Diagnosis'));
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Sarah'), findsOneWidget);

    // Tap "View all" - should remain on Home screen
    await tester.tap(find.text('View all'));
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Sarah'), findsOneWidget);

    // Scroll to and tap case action button - should remain on Home screen
    final caseAction = find.text('Continue diagnosis');
    await tester.ensureVisible(caseAction);
    await tester.pumpAndSettle();
    await tester.tap(caseAction);
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Sarah'), findsOneWidget);

    // Tap "History" tab on bottom nav - updates active tab state but stays on Home screen
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Sarah'), findsOneWidget);
  });
}
