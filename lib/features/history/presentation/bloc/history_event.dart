import '../../../../models/ad_case.dart';

/// Clean Architecture: Presentation Layer Events for Case History.
abstract class HistoryEvent {
  const HistoryEvent();
}

/// Triggered to load all saved cases from the repository.
class LoadHistoryEvent extends HistoryEvent {
  const LoadHistoryEvent();
}

/// Triggered when a new diagnosis or test outcome is saved.
class SaveCaseEvent extends HistoryEvent {
  final AdCase adCase;
  const SaveCaseEvent(this.adCase);
}

/// Triggered when an investigation is archived or removed.
class DeleteCaseEvent extends HistoryEvent {
  final String id;
  const DeleteCaseEvent(this.id);
}
