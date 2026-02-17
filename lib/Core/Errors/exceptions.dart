// technical exceptions for developers
// When user input is wrong
abstract class AppException implements Exception {
  final String message;
  AppException(this.message);
}

// 1. When user input is wrong
class ValidationException implements Exception {
  final String message;
  ValidationException(this.message);
  
  @override
  String toString() => 'ValidationException: $message';
}

// 2. When server has a problem
class ServerException implements Exception {
  final String message;
  final int? statusCode; // Optional: HTTP status code (404, 500, etc.)
  
  ServerException(this.message, {this.statusCode});
  
  @override
  String toString() => 'ServerException: $message (Code: $statusCode)';
}

// 3. When no internet connection
class NetworkException implements Exception {
  final String message;
  
  NetworkException(this.message);
  
  @override
  String toString() => 'NetworkException: $message';
}

// 4. When local storage has a problem
class CacheException implements Exception {
  final String message;
  
  CacheException(this.message);
  
  @override
  String toString() => 'CacheException: $message';
}

// 5. When authentication fails (wrong credentials)
class AuthenticationException implements Exception {
  final String message;
  
  AuthenticationException(this.message);
  
  @override
  String toString() => 'AuthenticationException: $message';
}

// 6. When data not found
class NotFoundException implements Exception {
  final String message;
  
  NotFoundException(this.message);
  
  @override
  String toString() => 'NotFoundException: $message';
}

class CancelledException implements Exception {
  final String message;
  CancelledException(this.message);
  
  @override
  String toString() => 'CancelledException: $message';
}