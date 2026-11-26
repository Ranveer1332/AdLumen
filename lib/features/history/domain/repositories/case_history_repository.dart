import '../../../../models/ad_case.dart';

/// Clean Architecture: Abstract Repository Contract for Case History.
/// Enables swapping between Cloud Firestore and Local Offline Memory
/// without altering any UI presentation logic.
abstract class ICaseHistoryRepository {
  /// Fetches all saved diagnostic cases.
  Future<List<AdCase>> getAllCases();

  /// Persists a new or updated diagnostic case.
  Future<void> saveCase(AdCase adCase);

  /// Deletes a case by its ID.
  Future<void> deleteCase(String id);
}
