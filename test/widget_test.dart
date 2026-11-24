import 'package:flutter_test/flutter_test.dart';
import 'package:ad_lumen/main.dart';

void main() {
  testWidgets('AdLumen Home screen renders Elements 1, 2, 3 & 4',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AdLumenApp());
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
    expect(find.text('(Sample cases shown for preview)'), findsOneWidget);
    expect(find.text('View all'), findsOneWidget);

    // Verify "View all" is clickable without errors
    await tester.tap(find.text('View all'));
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Sarah'), findsOneWidget);
  });
}
