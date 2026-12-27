import '../../domain/entities/diagnosis_hypothesis.dart';

/// Base class for every UI state the Diagnosis screen can be in.
abstract class DiagnosisState {
  const DiagnosisState();
}

/// 1. Resting state before the user submits the form.
class DiagnosisInitial extends DiagnosisState {
  const DiagnosisInitial();
}

/// 2. Waiting for Gemini (or fallback rules) to finish.
class DiagnosisLoading extends DiagnosisState {
  final String message;

  const DiagnosisLoading({
    this.message = 'AdLumen AI is analyzing your ad symptoms...',
  });
}

/// 3. Hypothesis is ready to display on Screen 3.
class DiagnosisSuccess extends DiagnosisState {
  final DiagnosisHypothesis hypothesis;
  final String campaignName;
  final String platformsText;

  const DiagnosisSuccess({
    required this.hypothesis,
    required this.campaignName,
    required this.platformsText,
  });
}

/// 4. Unrecoverable error occurred.
class DiagnosisFailure extends DiagnosisState {
  final String message;

  const DiagnosisFailure(this.message);
}
