import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/case_history_repository.dart';
import 'history_event.dart';
import 'history_state.dart';

/// Clean Architecture: Presentation Layer BLoC for Case History.
/// Manages loading, updating, and saving investigations across Home and History views.
class HistoryBloc extends Bloc<HistoryEvent, HistoryState> {
  final ICaseHistoryRepository repository;

  HistoryBloc({required this.repository}) : super(const HistoryInitial()) {
    on<LoadHistoryEvent>(_onLoadHistory);
    on<SaveCaseEvent>(_onSaveCase);
    on<DeleteCaseEvent>(_onDeleteCase);
  }

  Future<void> _onLoadHistory(
    LoadHistoryEvent event,
    Emitter<HistoryState> emit,
  ) async {
    emit(const HistoryLoading());
    try {
      final cases = await repository.getAllCases();
      emit(HistoryLoaded(cases));
    } catch (e) {
      emit(HistoryError('Failed to load investigation history: $e'));
    }
  }

  Future<void> _onSaveCase(
    SaveCaseEvent event,
    Emitter<HistoryState> emit,
  ) async {
    try {
      await repository.saveCase(event.adCase);
      final cases = await repository.getAllCases();
      emit(HistoryLoaded(cases));
    } catch (e) {
      emit(HistoryError('Failed to save investigation: $e'));
    }
  }

  Future<void> _onDeleteCase(
    DeleteCaseEvent event,
    Emitter<HistoryState> emit,
  ) async {
    try {
      await repository.deleteCase(event.id);
      final cases = await repository.getAllCases();
      emit(HistoryLoaded(cases));
    } catch (e) {
      emit(HistoryError('Failed to delete investigation: $e'));
    }
  }
}
