import '../../domain/entities/diagnosis_hypothesis.dart';

/// Clean Architecture Data Model: Extends the Domain Entity [DiagnosisHypothesis]
/// with JSON serialization capabilities to handle API responses from Gemini.
class DiagnosisHypothesisModel extends DiagnosisHypothesis {
  const DiagnosisHypothesisModel({
    required super.id,
    required super.hypothesis,
    required super.confidence,
    required super.observation,
    required super.testPlan,
    required super.testDuration,
    required super.recommendedBudget,
  });

  /// Factory to deserialize JSON received from Gemini REST API or cache.
  /// Includes safe fallbacks so missing or null keys will never crash the app.
  factory DiagnosisHypothesisModel.fromJson(Map<String, dynamic> json) {
    return DiagnosisHypothesisModel(
      id: json['id'] as String? ?? 'diag-${DateTime.now().millisecondsSinceEpoch}',
      hypothesis: json['hypothesis'] as String? ?? 'Audience Saturation & Creative Fatigue',
      confidence: json['confidence'] as String? ?? 'High',
      observation: json['observation'] as String? ??
          'Ad performance signals indicate saturation or delivery shock.',
      testPlan: json['testPlan'] as String? ??
          'Swap to fresh video hook or test an alternate creative format.',
      testDuration: json['testDuration'] as String? ?? '48 to 72 hours',
      recommendedBudget: json['recommendedBudget'] as String? ?? '₹500 - ₹1,000 / day',
    );
  }

  /// Serializes the model into a standard JSON map.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'hypothesis': hypothesis,
      'confidence': confidence,
      'observation': observation,
      'testPlan': testPlan,
      'testDuration': testDuration,
      'recommendedBudget': recommendedBudget,
    };
  }
}

