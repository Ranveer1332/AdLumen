import '../entities/diagnosis_hypothesis.dart';

/// Clean Architecture: Abstract Repository Contract for Diagnosis.
/// Defines WHAT data operations exist, without caring HOW they are retrieved
/// (Gemini API, REST HTTP, mock service, etc.).
abstract class IDiagnosisRepository {
  /// Analyzes user-provided ad performance symptoms and returns a [DiagnosisHypothesis].
  Future<DiagnosisHypothesis> getDiagnosis({
    required String adTitle,
    required String platform,
    required String symptomDescription,
    double? previousCpa,
    double? currentCpa,
  });
}
