import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/diagnosis_repository.dart';
import 'diagnosis_event.dart';
import 'diagnosis_state.dart';

/// Clean Architecture: Presentation Layer BLoC (Business Logic Component).
/// Decouples UI widgets from business rules and external data sources.
///
/// Pattern:
/// UI dispatches [DiagnosisEvent] -> BLoC processes with [IDiagnosisRepository] -> BLoC emits [DiagnosisState] -> UI re-renders.
class DiagnosisBloc extends Bloc<DiagnosisEvent, DiagnosisState> {
  final IDiagnosisRepository repository;

  DiagnosisBloc({required this.repository}) : super(const DiagnosisInitial()) {
    on<SubmitDiagnosisEvent>(_onSubmitDiagnosis);
    on<ResetDiagnosisEvent>(_onResetDiagnosis);
  }

  Future<void> _onSubmitDiagnosis(
    SubmitDiagnosisEvent event,
    Emitter<DiagnosisState> emit,
  ) async {
    emit(
      const DiagnosisLoading(
        message: 'AdLumen AI is analyzing your ad symptoms...',
      ),
    );

    try {
      final hypothesis = await repository.getDiagnosis(
        adTitle: event.adTitle,
        platform: event.platform,
        symptomDescription: event.symptomDescription,
        previousCpa: event.previousCpa,
        currentCpa: event.currentCpa,
      );

      emit(
        DiagnosisSuccess(
          hypothesis: hypothesis,
          campaignName: event.adTitle,
          platformsText: event.platform,
        ),
      );
    } catch (e) {
      emit(DiagnosisFailure('Failed to analyze ad symptoms: $e'));
    }
  }

  void _onResetDiagnosis(
    ResetDiagnosisEvent event,
    Emitter<DiagnosisState> emit,
  ) {
    emit(const DiagnosisInitial());
  }
}
