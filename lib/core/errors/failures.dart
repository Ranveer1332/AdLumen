/// Core Failure classes for Clean Architecture error handling.
/// In the Domain layer, all unexpected errors are mapped to domain [Failure]s.
abstract class Failure {
  final String message;
  const Failure(this.message);

  @override
  String toString() => message;
}

/// Returned when an external server or Gemini API fails.
class ServerFailure extends Failure {
  const ServerFailure([super.message = 'Diagnosis service temporarily unavailable.']);
}

/// Returned when there is no internet connection.
class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'No internet connection. Please check your network.']);
}

/// Returned when local storage or cache fails.
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Unable to load local case history.']);
}
