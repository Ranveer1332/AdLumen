import '../../domain/entities/diagnosis_hypothesis.dart';

/// Clean Architecture: Presentation Layer States for Diagnosis.
/// States represent the UI condition at any given moment.
abstract class DiagnosisState {
  const DiagnosisState();
}

/// Initial resting state before user initiates an investigation.
class DiagnosisInitial extends DiagnosisState {
  const DiagnosisInitial();
}

/// Emitted while the AI / local diagnostic engine is computing the hypothesis.
/// The UI reacts by showing an empathetic loading spinner or progress text.
class DiagnosisLoading extends DiagnosisState {
  final String message;
  const DiagnosisLoading({this.message = 'AdLumen AI is analyzing your ad symptoms...'});
}

/// Emitted when a hypothesis has been successfully formulated.
/// Holds the hypothesis data ready to be passed to Screen 3 (DiagnosisResultScreen).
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

/// Emitted if an unrecoverable failure occurs.
class DiagnosisFailure extends DiagnosisState {
  final String message;
  const DiagnosisFailure(this.message);
}
