import 'dart:developer' as developer;

import '../../domain/entities/diagnosis_hypothesis.dart';
import '../../domain/repositories/diagnosis_repository.dart';
import '../datasources/diagnosis_remote_data_source.dart';

/// Fulfills [IDiagnosisRepository]: tries Gemini API first, and safely
/// falls back to local deterministic rules if the API fails or has no key.
class DiagnosisRepositoryImpl implements IDiagnosisRepository {
  final IDiagnosisRemoteDataSource remoteDataSource;

  DiagnosisRepositoryImpl({IDiagnosisRemoteDataSource? remoteDataSource})
    : remoteDataSource = remoteDataSource ?? GeminiDiagnosisDataSource();

  @override
  Future<DiagnosisHypothesis> getDiagnosis({
    required String adTitle,
    required String platform,
    required String symptomDescription,
    double? previousCpa,
    double? currentCpa,
  }) async {
    try {
      return await remoteDataSource.getGeminiDiagnosis(
        adTitle: adTitle,
        platform: platform,
        symptomDescription: symptomDescription,
        previousCpa: previousCpa,
        currentCpa: currentCpa,
      );
    } catch (e) {
      developer.log(
        'Gemini unavailable ($e). Falling back to local rules.',
        name: 'AdLumen.DiagnosisRepository',
      );
      return _generateLocalDeterministicHypothesis(
        platform: platform,
        symptomDescription: symptomDescription,
        previousCpa: previousCpa,
        currentCpa: currentCpa,
      );
    }
  }

  DiagnosisHypothesis _generateLocalDeterministicHypothesis({
    required String platform,
    required String symptomDescription,
    double? previousCpa,
    double? currentCpa,
  }) {
    String hypothesisTitle = 'Audience Saturation & Creative Fatigue';
    String testPlanAction = 'Swap to fresh video hook or image variant';
    String observationText =
        'Your ad in $platform shows clear patterns of creative saturation. When the same audience sees your creative too many times without a fresh visual angle, click-through rates drop and CPA spikes.';

    final symptomsLower = symptomDescription.toLowerCase();

    if (symptomsLower.contains('message') ||
        symptomsLower.contains('lead') ||
        symptomsLower.contains('whatsapp')) {
      hypothesisTitle = 'Destination Messaging Drop-off';
      testPlanAction = 'Test Instagram Direct vs WhatsApp destination';
      observationText =
          'Messages dropped significantly. In $platform, messaging campaigns often falter when the instant greeting prompt is confusing or the messaging destination is slow to respond.';
    } else if (previousCpa != null &&
        currentCpa != null &&
        currentCpa > previousCpa) {
      final pct = (((currentCpa - previousCpa) / previousCpa) * 100).round();
      hypothesisTitle = 'Delivery Shock after Budget Shift';
      testPlanAction = 'Stabilize daily budget at incremental +15% step';
      observationText =
          'CPA increased by ~$pct% (from ₹$previousCpa to ₹$currentCpa). Increasing spend too fast resets Meta\'s learning phase, causing temporary delivery instability.';
    } else if (symptomsLower.contains('click') ||
        symptomsLower.contains('ctr') ||
        symptomsLower.contains('hook')) {
      hypothesisTitle = 'Creative Hook Decay';
      testPlanAction =
          'A/B test the first 3 seconds with a customer problem question';
      observationText =
          'User engagement fell in $platform. Viewers are scrolling past the opening frame before understanding your value offer.';
    }

    return DiagnosisHypothesis(
      id: 'diag-${DateTime.now().millisecondsSinceEpoch}',
      hypothesis: hypothesisTitle,
      confidence: 'High',
      observation: observationText,
      testPlan: testPlanAction,
      testDuration: '48 to 72 hours',
      recommendedBudget: '₹500 - ₹1,000 / day',
    );
  }
}
