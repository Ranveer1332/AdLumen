import '../../../../models/ad_case.dart';

/// Base class for all events handled by [HistoryBloc].
abstract class HistoryEvent {
  const HistoryEvent();
}

/// Loads all saved diagnostic cases from [ICaseHistoryRepository].
class LoadHistoryEvent extends HistoryEvent {
  const LoadHistoryEvent();
}

/// Adds a new case or updates an existing case with the same ID.
class SaveCaseEvent extends HistoryEvent {
  final AdCase adCase;

  const SaveCaseEvent(this.adCase);
}

/// Deletes a case by its unique ID.
class DeleteCaseEvent extends HistoryEvent {
  final String id;

  const DeleteCaseEvent(this.id);
}
