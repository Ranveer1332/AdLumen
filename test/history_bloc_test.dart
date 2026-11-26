import 'package:flutter_test/flutter_test.dart';
import 'package:ad_lumen/features/history/data/repositories/case_history_repository_impl.dart';
import 'package:ad_lumen/features/history/presentation/bloc/history_bloc.dart';
import 'package:ad_lumen/features/history/presentation/bloc/history_event.dart';
import 'package:ad_lumen/features/history/presentation/bloc/history_state.dart';
import 'package:ad_lumen/models/ad_case.dart';

void main() {
  group('HistoryBloc Tests', () {
    late CaseHistoryRepositoryImpl repository;
    late HistoryBloc bloc;

    setUp(() {
      repository = CaseHistoryRepositoryImpl();
      bloc = HistoryBloc(repository: repository);
    });

    tearDown(() {
      bloc.close();
    });

    test('initial state is HistoryInitial', () {
      expect(bloc.state, isA<HistoryInitial>());
    });

    test('LoadHistoryEvent loads all initial sample cases', () async {
      final expectedStates = [
        isA<HistoryLoading>(),
        isA<HistoryLoaded>().having(
          (s) => s.cases.length,
          'cases length',
          AdCase.sampleCases.length,
        ),
      ];

      expectLater(bloc.stream, emitsInOrder(expectedStates));

      bloc.add(const LoadHistoryEvent());
    });

    test('SaveCaseEvent prepends new case to history', () async {
      const newCase = AdCase(
        id: 'test-new-case',
        title: 'New Video Creative Test',
        platform: 'Instagram Reels',
        lastUpdatedText: 'Just now',
        statusText: 'Ready to run',
        statusType: CaseStatusType.readyToRun,
        stepDescription: 'Test plan saved',
        actionLabel: 'View test plan',
        actionType: CaseActionType.viewTestPlan,
        isSamplePreview: false,
      );

      bloc.add(const SaveCaseEvent(newCase));

      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<HistoryLoaded>().having(
            (s) => s.cases.first.id,
            'newest case id at index 0',
            'test-new-case',
          ),
        ),
      );
    });

    test('DeleteCaseEvent removes case from history', () async {
      bloc.add(const DeleteCaseEvent('case-messages-drop'));

      await expectLater(
        bloc.stream,
        emitsThrough(
          isA<HistoryLoaded>().having(
            (s) => s.cases.any((c) => c.id == 'case-messages-drop'),
            'case is removed',
            false,
          ),
        ),
      );
    });
  });
}
