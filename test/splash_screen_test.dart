import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ad_lumen/features/history/data/repositories/case_history_repository_impl.dart';
import 'package:ad_lumen/features/history/presentation/bloc/history_bloc.dart';
import 'package:ad_lumen/features/history/presentation/bloc/history_event.dart';
import 'package:ad_lumen/screens/splash_screen.dart';
import 'package:ad_lumen/screens/main_navigation_screen.dart';

void main() {
  testWidgets('SplashScreen displays brand and navigates to MainNavigationScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      BlocProvider(
        create: (_) => HistoryBloc(
          repository: CaseHistoryRepositoryImpl(),
        )..add(const LoadHistoryEvent()),
        child: const MaterialApp(
          home: SplashScreen(
            duration: Duration(milliseconds: 500),
            autoNavigate: true,
          ),
        ),
      ),
    );

    // Initial render shows brand name and subtitle
    expect(find.text('AdLumen'), findsOneWidget);
    expect(find.text('AI-Powered Ad Diagnostic Intelligence'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // Advance time to complete navigation
    await tester.pumpAndSettle(const Duration(milliseconds: 600));

    // Verify MainNavigationScreen has replaced SplashScreen
    expect(find.byType(MainNavigationScreen), findsOneWidget);
    expect(find.text('Good morning, Sarah'), findsOneWidget);
  });
}
