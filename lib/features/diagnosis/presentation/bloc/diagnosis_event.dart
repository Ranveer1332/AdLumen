/// Base class for all user actions (events) in the Diagnosis flow.
abstract class DiagnosisEvent {
  const DiagnosisEvent();
}

/// Fired when the user taps "Analyze with AdLumen" on Screen 2.
class SubmitDiagnosisEvent extends DiagnosisEvent {
  final String adTitle;
  final String platform;
  final String symptomDescription;
  final double? previousCpa;
  final double? currentCpa;

  const SubmitDiagnosisEvent({
    required this.adTitle,
    required this.platform,
    required this.symptomDescription,
    this.previousCpa,
    this.currentCpa,
  });
}

/// Fired to reset the diagnosis flow back to its resting state.
class ResetDiagnosisEvent extends DiagnosisEvent {
  const ResetDiagnosisEvent();
}
