// user-friendly failures for UI
// Base class
abstract class Failure {
  final String message;
  Failure(this.message);
}

// Different types of failures
class ValidationFailure extends Failure {
  ValidationFailure(super.message);
}

class ServerFailure extends Failure {
  ServerFailure(super.message);
}

class NetworkFailure extends Failure {
  NetworkFailure(super.message);
}

class CacheFailure extends Failure {
  CacheFailure(super.message);
}