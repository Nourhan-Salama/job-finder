

import 'package:job_finder_n/Features/Authentication/Domain/Entities/user.dart';

abstract class AuthRepository {

  Future<User> login({required String password, required String email});

  Future<User> signUp({
    required String name,
    required String email,
    required String password,
    String? phone,
  });
  
   Future<bool> checkEmailVerified({required String email});

  Future<void> logout();

  Future<User?> getCurrentUser();

 

  Future<bool> isLoggedIn();

  Future<void> forgetPassword({required String email});

  // method for Google Sign-In
  Future<User> signInWithGoogle();
}
