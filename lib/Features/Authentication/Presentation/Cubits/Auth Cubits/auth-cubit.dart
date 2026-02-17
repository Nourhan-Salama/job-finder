

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:job_finder_n/Core/Errors/exceptions.dart';
import 'package:job_finder_n/Features/Authentication/Domain/usecases/check_email_verified_usecase.dart';
import 'package:job_finder_n/Features/Authentication/Domain/usecases/forget-password-usecase.dart';
import 'package:job_finder_n/Features/Authentication/Domain/usecases/get-current-user-usecase.dart';
import 'package:job_finder_n/Features/Authentication/Domain/usecases/is-logged-in-usecase.dart';
import 'package:job_finder_n/Features/Authentication/Domain/usecases/login-usecase.dart';
import 'package:job_finder_n/Features/Authentication/Domain/usecases/login-with-google-use-case.dart';
import 'package:job_finder_n/Features/Authentication/Domain/usecases/logout-usecase.dart';
import 'package:job_finder_n/Features/Authentication/Domain/usecases/sign-up-usecase.dart';
import 'package:job_finder_n/Features/Authentication/Presentation/Cubits/Auth%20Cubits/auth-state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final SignUpUsecase signUpUseCase;
  final ForgetPasswordUsecase forgetPasswordUseCase;
  final GetCurrentUserUsecase getCurrentUserUseCase;
  final IsLoggedIn isLoggedInUseCase;
  final CheckEmailVerifiedUsecase checkEmailVerifiedUseCase;
  final LogoutUsecase logoutUseCase;
   final GoogleSignInUseCase googleSignInUseCase;
  
  AuthCubit({
    required this.loginUseCase,
    required this.signUpUseCase,
    required this.forgetPasswordUseCase,
    required this.logoutUseCase,
    required this.getCurrentUserUseCase,
    required this.isLoggedInUseCase,
    required this.checkEmailVerifiedUseCase,
     required this.googleSignInUseCase,
  }) : super(AuthInitial());

  // Login method
  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());
    try {
      final user = await loginUseCase(email: email, password: password);
      emit(LoginSuccess(user));
    } on ValidationException catch (e) {
      emit(AuthError(message: e.message, type: ErrorType.validation));
    } on AuthenticationException catch (e) {
      emit(AuthError(message: e.message, type: ErrorType.authentication));
    } on NetworkException catch (e) {
      emit(AuthError(message: 'No internet connection', type: ErrorType.network));
    } on ServerException catch (e) {
      emit(AuthError(message: e.message, type: ErrorType.server));
    } catch (e) {
      emit(AuthError(message: 'Something went wrong', type: ErrorType.unknown));
    }
  }

  // Sign up method
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    String? phone,
  }) async {
    emit(AuthLoading());
    try {
      final user = await signUpUseCase(
        name: name,
        email: email,
        password: password,
        phone: phone,
      );
      emit(SignUpSuccess(user));
    } on ValidationException catch (e) {
      emit(AuthError(message: e.message, type: ErrorType.validation));
    } on AuthenticationException catch (e) {
      emit(AuthError(message: e.message, type: ErrorType.authentication));
    } on NetworkException catch (e) {
      emit(AuthError(message: 'No internet connection', type: ErrorType.network));
    } on ServerException catch (e) {
      emit(AuthError(message: e.message, type: ErrorType.server));
    } catch (e) {
      emit(AuthError(message: 'Something went wrong', type: ErrorType.unknown));
    }
  }

  // Forget password method
  Future<void> forgetPassword({required String email}) async {
    emit(AuthLoading());
    try {
      await forgetPasswordUseCase(email: email);
      emit(ForgetPasswordSuccess('Password reset email sent!'));
    } on ValidationException catch (e) {
      emit(AuthError(message: e.message, type: ErrorType.validation));
    } on NotFoundException catch (e) {
      emit(AuthError(message: 'Email not found', type: ErrorType.notFound));
    } on NetworkException catch (e) {
      emit(AuthError(message: 'No internet connection', type: ErrorType.network));
    } on ServerException catch (e) {
      emit(AuthError(message: e.message, type: ErrorType.server));
    } catch (e) {
      emit(AuthError(message: 'Something went wrong', type: ErrorType.unknown));
    }
  }

  //  Check Email Verified 
  Future<void> checkEmailVerified({required String email}) async {
    emit(AuthLoading());
    try {
      final isVerified = await checkEmailVerifiedUseCase(email: email);
      emit(EmailVerificationSuccess(isVerified));
    } on ValidationException catch (e) {
      emit(AuthError(message: e.message, type: ErrorType.validation));
    } on NetworkException catch (e) {
      emit(AuthError(message: 'No internet connection', type: ErrorType.network));
    } on ServerException catch (e) {
      emit(AuthError(message: e.message, type: ErrorType.server));
    } catch (e) {
      emit(AuthError(message: 'Something went wrong', type: ErrorType.unknown));
    }
  }

   //  Get Current User
  Future<void> getCurrentUser() async {
    try {
      final user = await getCurrentUserUseCase();
      if (user != null) {
        emit(LoginSuccess(user)); // User found
      } else {
        emit(AuthInitial()); // No user, show login
      }
    } catch (e) {
      // If error, treat as logged out
      emit(AuthInitial());
    }
  }

  // Logout method
  Future<void> logout() async {
    emit(AuthLoading());
    try {
      await logoutUseCase();
      emit(LogoutSuccess());
    } catch (e) {
      emit(AuthError(message: 'Failed to logout', type: ErrorType.unknown));
    }
  }

   //Check Login Status 
  Future<void> checkLoginStatus() async {
    try {
      final isLoggedIn = await isLoggedInUseCase();
      if (isLoggedIn) {
        await getCurrentUser(); // Get user data
      } else {
        emit(AuthInitial()); // Not logged in
      }
    } catch (e) {
      // If error, treat as logged out
      emit(AuthInitial());
    }
  }
  Future<void> signInWithGoogle() async {
    emit(AuthLoading());
    try {
      final user = await googleSignInUseCase();
      emit(GoogleSignInSuccess(user));
    } on CancelledException catch (e) {
      // User cancelled, don't show error
      emit(AuthInitial());
    } on NetworkException catch (e) {
      emit(AuthError(
        message: 'No internet connection',
        type: ErrorType.network,
      ));
    } on ServerException catch (e) {
      emit(AuthError(
        message: e.message,
        type: ErrorType.server,
      ));
    } catch (e) {
      emit(AuthError(
        message: 'Failed to sign in with Google',
        type: ErrorType.unknown,
      ));
    }
  }
}
