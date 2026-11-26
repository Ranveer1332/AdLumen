import 'package:flutter_test/flutter_test.dart';
import 'package:ad_lumen/features/diagnosis/domain/entities/diagnosis_hypothesis.dart';
import 'package:ad_lumen/features/diagnosis/domain/repositories/diagnosis_repository.dart';
import 'package:ad_lumen/features/diagnosis/presentation/bloc/diagnosis_bloc.dart';
import 'package:ad_lumen/features/diagnosis/presentation/bloc/diagnosis_event.dart';
import 'package:ad_lumen/features/diagnosis/presentation/bloc/diagnosis_state.dart';
import 'package:ad_lumen/features/diagnosis/data/repositories/diagnosis_repository_impl.dart';

class MockSuccessDiagnosisRepository implements IDiagnosisRepository {
  @override
  Future<DiagnosisHypothesis> getDiagnosis({
    required String adTitle,
    required String platform,
    required String symptomDescription,
    double? previousCpa,
    double? currentCpa,
  }) async {
    return const DiagnosisHypothesis(
      id: 'mock-1',
      hypothesis: 'Audience Fatigue',
      confidence: 'High',
      observation: 'Test observation',
      testPlan: 'Swap creative format',
      testDuration: '48 to 72 hours',
      recommendedBudget: '₹500 - ₹1,000 / day',
    );
  }
}

void main() {
  group('DiagnosisBloc Tests', () {
    test('initial state is DiagnosisInitial', () {
      final bloc = DiagnosisBloc(repository: MockSuccessDiagnosisRepository());
      expect(bloc.state, isA<DiagnosisInitial>());
      bloc.close();
    });

    test('emits [DiagnosisLoading, DiagnosisSuccess] on successful submit', () async {
      final bloc = DiagnosisBloc(repository: MockSuccessDiagnosisRepository());

      final expectedStates = [
        isA<DiagnosisLoading>(),
        isA<DiagnosisSuccess>(),
      ];

      expectLater(bloc.stream, emitsInOrder(expectedStates));

      bloc.add(const SubmitDiagnosisEvent(
        adTitle: 'Test Ad',
        platform: 'Instagram Reels',
        symptomDescription: 'CPA doubled',
        previousCpa: 200,
        currentCpa: 400,
      ));
    });

    test('resets to DiagnosisInitial on ResetDiagnosisEvent', () async {
      final bloc = DiagnosisBloc(repository: MockSuccessDiagnosisRepository());

      expectLater(bloc.stream, emitsInOrder([isA<DiagnosisInitial>()]));

      bloc.add(const ResetDiagnosisEvent());
    });

    test('DiagnosisRepositoryImpl safely falls back locally when no API key is provided', () async {
      final repo = DiagnosisRepositoryImpl();
      final result = await repo.getDiagnosis(
        adTitle: 'Summer Promo',
        platform: 'Instagram Stories',
        symptomDescription: 'Messages stopped coming',
        previousCpa: 250,
        currentCpa: 500,
      );

      expect(result.hypothesis, contains('Messaging'));
      expect(result.recommendedBudget, contains('₹'));
    });
  });
}

