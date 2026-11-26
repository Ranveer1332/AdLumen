/// Clean Architecture: Presentation Layer Events for Diagnosis.
/// Events represent actions triggered by the user in the UI.
abstract class DiagnosisEvent {
  const DiagnosisEvent();
}

/// Triggered when the user taps "Analyze with AdLumen" on Screen 2.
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

/// Triggered to reset the diagnostic flow back to initial state.
class ResetDiagnosisEvent extends DiagnosisEvent {
  const ResetDiagnosisEvent();
}

