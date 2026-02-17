
import 'package:job_finder_n/Core/Utils/validators.dart';
import 'package:job_finder_n/Features/Authentication/Domain/Entities/user.dart';
import 'package:job_finder_n/Features/Authentication/Domain/repositories/auth-repository.dart';

class LoginUseCase {
  final AuthRepository repository;
  
  LoginUseCase(this.repository); // constructor to receive repository
  
  Future<User> call({ // call method does the acutual work
    required String email,
    required String password,
  }) async {
    
     // ✅ Validate all at once
    Validators.validateFields({
      'email': Validators.validateEmail(email),
      'password': Validators.validatePassword(password),
    });
    
    // Call repository
    return await repository.login(email: email, password: password);
  }
}