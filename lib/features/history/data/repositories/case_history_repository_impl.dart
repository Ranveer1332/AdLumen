import '../../../../models/ad_case.dart';
import '../../domain/repositories/case_history_repository.dart';

/// Offline-first in-memory implementation of [ICaseHistoryRepository].
/// Seeded with [AdCase.sampleCases] so Home and History always have data.
/// Can be swapped for Cloud Firestore later without changing any BLoC or UI.
class CaseHistoryRepositoryImpl implements ICaseHistoryRepository {
  final List<AdCase> _cases;

  CaseHistoryRepositoryImpl({List<AdCase>? initialCases})
    : _cases = List<AdCase>.from(initialCases ?? AdCase.sampleCases);

  @override
  Future<List<AdCase>> getAllCases() async {
    return List<AdCase>.unmodifiable(_cases);
  }

  @override
  Future<void> saveCase(AdCase adCase) async {
    final existingIndex = _cases.indexWhere((c) => c.id == adCase.id);
    if (existingIndex >= 0) {
      _cases[existingIndex] = adCase;
    } else {
      _cases.insert(0, adCase);
    }
  }

  @override
  Future<void> deleteCase(String id) async {
    _cases.removeWhere((c) => c.id == id);
  }
}
