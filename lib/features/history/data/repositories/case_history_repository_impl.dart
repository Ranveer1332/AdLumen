import '../../../../models/ad_case.dart';
import '../../domain/repositories/case_history_repository.dart';

/// Clean Architecture Repository Implementation for Case History.
/// Provides offline-first, in-memory persistence initialized with realistic sample cases.
/// Ensures 100% stable execution and instant feedback without external setup requirements.
class CaseHistoryRepositoryImpl implements ICaseHistoryRepository {
  final List<AdCase> _cases;

  CaseHistoryRepositoryImpl({List<AdCase>? initialCases})
      : _cases = List<AdCase>.from(initialCases ?? AdCase.sampleCases);

  @override
  Future<List<AdCase>> getAllCases() async {
    // Return an unmodifiable copy to protect internal state
    return List<AdCase>.unmodifiable(_cases);
  }

  @override
  Future<void> saveCase(AdCase adCase) async {
    final existingIndex = _cases.indexWhere((c) => c.id == adCase.id);
    if (existingIndex >= 0) {
      _cases[existingIndex] = adCase;
    } else {
      // Prepend newest cases to top of the list
      _cases.insert(0, adCase);
    }
  }

  @override
  Future<void> deleteCase(String id) async {
    _cases.removeWhere((c) => c.id == id);
  }
}
