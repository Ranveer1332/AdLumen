import '../../../../models/ad_case.dart';

/// Base class for every state emitted by [HistoryBloc].
abstract class HistoryState {
  const HistoryState();
}

class HistoryInitial extends HistoryState {
  const HistoryInitial();
}

class HistoryLoading extends HistoryState {
  const HistoryLoading();
}

class HistoryLoaded extends HistoryState {
  final List<AdCase> cases;

  const HistoryLoaded(this.cases);
}

class HistoryError extends HistoryState {
  final String message;

  const HistoryError(this.message);
}
