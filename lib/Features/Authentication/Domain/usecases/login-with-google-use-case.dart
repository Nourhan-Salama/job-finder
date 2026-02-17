import 'package:job_finder_n/Features/Authentication/Domain/Entities/user.dart';
import 'package:job_finder_n/Features/Authentication/Domain/repositories/auth-repository.dart';

class GoogleSignInUseCase {
  final AuthRepository repository;
  
  GoogleSignInUseCase(this.repository);
  
  Future<User> call() async {
    // Google handles email/password validation
    return await repository.signInWithGoogle();
  }
}