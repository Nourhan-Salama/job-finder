// presentation/cubit/auth_state.dart

import 'package:job_finder_n/Features/Authentication/Domain/Entities/user.dart';

// Base state
abstract class AuthState {}

// Initial state
class AuthInitial extends AuthState {}

// Loading state (shows spinner)
class AuthLoading extends AuthState {}

// ✅ Success states (YOU WERE MISSING THESE!)
class LoginSuccess extends AuthState {
  final User user;
  LoginSuccess(this.user);
}

class SignUpSuccess extends AuthState {
  final User user;
  SignUpSuccess(this.user);
}

class ForgetPasswordSuccess extends AuthState {
  final String message;
  ForgetPasswordSuccess(this.message);
}

class EmailVerificationSuccess extends AuthState {
  final bool isVerified;
  EmailVerificationSuccess(this.isVerified);
}

class LogoutSuccess extends AuthState {}

// Error state
class AuthError extends AuthState {
  final String message;      // Error message to show user
  final ErrorType type;      // Type of error
  
  AuthError({required this.message, required this.type});
}

class GoogleSignInSuccess extends AuthState {
  final User user;
  GoogleSignInSuccess(this.user);
}

// Error types
enum ErrorType {
  validation,      // User input wrong
  network,         // No internet
  server,          // Backend problem
  authentication,  // Wrong credentials
  notFound,        // Data not found
  cache,           // Storage problem
  unknown,         // Other errors
}