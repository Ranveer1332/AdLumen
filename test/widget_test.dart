import 'package:flutter_test/flutter_test.dart';
import 'package:ad_lumen/main.dart';

void main() {
  testWidgets('AdLumen Home screen renders Top Header Bar (Element 1)',
      (WidgetTester tester) async {
    await tester.pumpWidget(const AdLumenApp());
    await tester.pumpAndSettle();

    // Verify Brand Header elements
    expect(find.text('AdLumen'), findsOneWidget);
    expect(find.text('HOME'), findsOneWidget);

    // Verify Profile avatar initial
    expect(find.text('S'), findsOneWidget);

    // Verify Profile avatar is clickable
    await tester.tap(find.text('S'));
    await tester.pumpAndSettle();
    expect(find.text('AdLumen'), findsOneWidget);
  });
}
