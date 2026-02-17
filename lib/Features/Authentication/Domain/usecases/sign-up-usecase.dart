import 'package:job_finder_n/Core/Utils/validators.dart';
import 'package:job_finder_n/Features/Authentication/Domain/Entities/user.dart';
import 'package:job_finder_n/Features/Authentication/Domain/repositories/auth-repository.dart';

class SignUpUsecase {
  final AuthRepository repository;
  SignUpUsecase(this.repository);

 Future<User> call({
    required String name,
    required String email,
    required String password,
    String? phone,
 }) async{
 // Validate all at once 
 Validators.validateFields(
  {
    'name': Validators.validateName(name),
    'email': Validators.validateEmail(email),
    'password': Validators.validatePassword(password),
    'phone': Validators.validatePhone(phone),
  }
 );
  return await repository.signUp(name: name, email: email, password: password);
 }
}

