import 'package:ad_lumen/features/history/data/repositories/case_history_repository_impl.dart';
import 'package:ad_lumen/features/history/presentation/bloc/history_bloc.dart';
import 'package:ad_lumen/features/history/presentation/bloc/history_event.dart';
import 'package:ad_lumen/features/history/presentation/bloc/history_state.dart';
import 'package:ad_lumen/models/ad_case.dart';
import 'package:flutter_test/flutter_test.dart';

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

    test('LoadHistoryEvent emits [HistoryLoading, HistoryLoaded]', () async {
      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([
          isA<HistoryLoading>(),
          isA<HistoryLoaded>().having(
            (s) => s.cases.length,
            'cases length',
            AdCase.sampleCases.length,
          ),
        ]),
      );

      bloc.add(const LoadHistoryEvent());
      await expectation;
    });

    test('SaveCaseEvent prepends new case and updates existing case', () async {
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

      final firstSave = expectLater(
        bloc.stream,
        emitsThrough(
          isA<HistoryLoaded>().having(
            (s) => s.cases.first.id,
            'newest case id at index 0',
            'test-new-case',
          ),
        ),
      );
      bloc.add(const SaveCaseEvent(newCase));
      await firstSave;

      const updatedCase = AdCase(
        id: 'test-new-case',
        title: 'Updated Creative Test',
        platform: 'Instagram Reels',
        lastUpdatedText: 'Just now',
        statusText: 'Results submitted',
        statusType: CaseStatusType.resultsSubmitted,
        stepDescription: 'Outcome recorded',
        actionLabel: 'View test results',
        actionType: CaseActionType.viewTestResults,
        isSamplePreview: false,
      );

      final secondSave = expectLater(
        bloc.stream,
        emitsThrough(
          isA<HistoryLoaded>().having(
            (s) => s.cases.first.title,
            'updated title without duplicating',
            'Updated Creative Test',
          ),
        ),
      );
      bloc.add(const SaveCaseEvent(updatedCase));
      await secondSave;

      expect(
        (await repository.getAllCases()).length,
        AdCase.sampleCases.length + 1,
      );
    });

    test('DeleteCaseEvent removes case from history', () async {
      final expectation = expectLater(
        bloc.stream,
        emitsThrough(
          isA<HistoryLoaded>().having(
            (s) => s.cases.any((c) => c.id == 'case-messages-drop'),
            'case is removed',
            false,
          ),
        ),
      );

      bloc.add(const DeleteCaseEvent('case-messages-drop'));
      await expectation;
    });
  });
}
