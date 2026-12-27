import 'dart:io';

import 'package:ad_lumen/features/diagnosis/data/datasources/diagnosis_remote_data_source.dart';
import 'package:ad_lumen/features/diagnosis/data/models/diagnosis_hypothesis_model.dart';
import 'package:ad_lumen/features/diagnosis/data/repositories/diagnosis_repository_impl.dart';
import 'package:ad_lumen/features/diagnosis/domain/entities/diagnosis_hypothesis.dart';
import 'package:ad_lumen/features/diagnosis/domain/repositories/diagnosis_repository.dart';
import 'package:ad_lumen/features/diagnosis/presentation/bloc/diagnosis_bloc.dart';
import 'package:ad_lumen/features/diagnosis/presentation/bloc/diagnosis_event.dart';
import 'package:ad_lumen/features/diagnosis/presentation/bloc/diagnosis_state.dart';
import 'package:flutter_test/flutter_test.dart';

class _MockSuccessDiagnosisRepository implements IDiagnosisRepository {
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

class _MockFailureDiagnosisRepository implements IDiagnosisRepository {
  @override
  Future<DiagnosisHypothesis> getDiagnosis({
    required String adTitle,
    required String platform,
    required String symptomDescription,
    double? previousCpa,
    double? currentCpa,
  }) async {
    throw Exception('Unexpected repository error');
  }
}

class _OfflineRemoteDataSource implements IDiagnosisRemoteDataSource {
  @override
  Future<DiagnosisHypothesisModel> getGeminiDiagnosis({
    required String adTitle,
    required String platform,
    required String symptomDescription,
    double? previousCpa,
    double? currentCpa,
  }) async {
    throw const SocketException('No internet connection');
  }
}

void main() {
  group('DiagnosisBloc Tests', () {
    test('initial state is DiagnosisInitial', () {
      final bloc = DiagnosisBloc(repository: _MockSuccessDiagnosisRepository());
      expect(bloc.state, isA<DiagnosisInitial>());
      bloc.close();
    });

    test('emits [DiagnosisLoading, DiagnosisSuccess] on submit', () async {
      final bloc = DiagnosisBloc(repository: _MockSuccessDiagnosisRepository());
      addTearDown(bloc.close);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([isA<DiagnosisLoading>(), isA<DiagnosisSuccess>()]),
      );

      bloc.add(
        const SubmitDiagnosisEvent(
          adTitle: 'Test Ad',
          platform: 'Instagram Reels',
          symptomDescription: 'CPA doubled',
          previousCpa: 200,
          currentCpa: 400,
        ),
      );

      await expectation;
    });

    test('emits [DiagnosisLoading, DiagnosisFailure] on error', () async {
      final bloc = DiagnosisBloc(repository: _MockFailureDiagnosisRepository());
      addTearDown(bloc.close);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([isA<DiagnosisLoading>(), isA<DiagnosisFailure>()]),
      );

      bloc.add(
        const SubmitDiagnosisEvent(
          adTitle: 'Test Ad',
          platform: 'Instagram Reels',
          symptomDescription: 'Messages dropped',
        ),
      );

      await expectation;
    });

    test('resets to DiagnosisInitial on ResetDiagnosisEvent', () async {
      final bloc = DiagnosisBloc(repository: _MockSuccessDiagnosisRepository());
      addTearDown(bloc.close);

      final expectation = expectLater(
        bloc.stream,
        emitsInOrder([isA<DiagnosisInitial>()]),
      );

      bloc.add(const ResetDiagnosisEvent());
      await expectation;
    });

    test(
      'DiagnosisRepositoryImpl falls back locally when no API key is set',
      () async {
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
      },
    );

    test(
      'DiagnosisRepositoryImpl falls back locally on SocketException (offline)',
      () async {
        final repo = DiagnosisRepositoryImpl(
          remoteDataSource: _OfflineRemoteDataSource(),
        );
        final result = await repo.getDiagnosis(
          adTitle: 'Budget Test',
          platform: 'Facebook Feed',
          symptomDescription: 'CPA spiked after scaling budget',
          previousCpa: 200,
          currentCpa: 300,
        );

        expect(result.hypothesis, 'Delivery Shock after Budget Shift');
        expect(result.observation, contains('~50%'));
      },
    );
  });
}
