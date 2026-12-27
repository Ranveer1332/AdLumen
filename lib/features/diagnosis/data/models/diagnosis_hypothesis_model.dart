import '../../domain/entities/diagnosis_hypothesis.dart';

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

  static String _asString(dynamic value, String fallback) {
    if (value == null) return fallback;
    final text = value.toString().trim();
    return text.isEmpty ? fallback : text;
  }

  static String _parseConfidence(dynamic value) {
    if (value is num) {
      if (value >= 0.75) return 'High';
      if (value >= 0.45) return 'Moderate';
      return 'Exploratory';
    }
    return _asString(value, 'High');
  }

  static String _parseBudget(dynamic value) {
    if (value is num) {
      return '₹${value.toStringAsFixed(0)} / day';
    }
    return _asString(value, '₹500 - ₹1,000 / day');
  }

  factory DiagnosisHypothesisModel.fromJson(Map<String, dynamic> json) {
    return DiagnosisHypothesisModel(
      id: _asString(
        json['id'],
        'diag-${DateTime.now().millisecondsSinceEpoch}',
      ),
      hypothesis: _asString(
        json['hypothesis'],
        'Audience Saturation & Creative Fatigue',
      ),
      confidence: _parseConfidence(json['confidence']),
      observation: _asString(
        json['observation'],
        'Ad performance signals indicate saturation or delivery shock.',
      ),
      testPlan: _asString(
        json['testPlan'],
        'Swap to fresh video hook or test an alternate creative format.',
      ),
      testDuration: _asString(json['testDuration'], '48 to 72 hours'),
      recommendedBudget: _parseBudget(json['recommendedBudget']),
    );
  }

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
