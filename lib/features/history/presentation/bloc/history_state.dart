import '../../../../models/ad_case.dart';

/// Clean Architecture: Presentation Layer States for Case History.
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
