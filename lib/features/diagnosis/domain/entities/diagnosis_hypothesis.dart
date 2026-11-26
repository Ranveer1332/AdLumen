/// Clean Architecture: Domain Entity representing an AI-generated diagnosis.
/// Pure Dart class: No Flutter UI widgets, no HTTP libraries, no database dependencies.
class DiagnosisHypothesis {
  /// Unique identifier for this diagnostic result.
  final String id;

  /// Plain-English explanation of why performance shifted (e.g. audience fatigue).
  final String hypothesis;

  /// Confidence rating ('High', 'Moderate', 'Exploratory').
  final String confidence;

  /// What metric changes triggered this diagnosis (e.g. "CPA increased 40% after creative refresh").
  final String observation;

  /// Step-by-step 1-variable test plan to execute manually in Meta Ads Manager.
  final String testPlan;

  /// Estimated duration for the test (e.g. "48 to 72 hours").
  final String testDuration;

  /// Recommended daily test budget (e.g. "₹500 - ₹1,000 / day").
  final String recommendedBudget;

  const DiagnosisHypothesis({
    required this.id,
    required this.hypothesis,
    required this.confidence,
    required this.observation,
    required this.testPlan,
    required this.testDuration,
    required this.recommendedBudget,
  });
}
