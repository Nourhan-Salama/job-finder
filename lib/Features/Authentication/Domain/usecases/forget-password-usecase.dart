import 'package:job_finder_n/Core/Utils/validators.dart';
import 'package:job_finder_n/Features/Authentication/Domain/repositories/auth-repository.dart';

class ForgetPasswordUsecase{
  final AuthRepository repository;
  ForgetPasswordUsecase(this.repository);

  Future <void> call({required String email}) async {
    // validate email 
    Validators.validateEmail(email);
    return await repository.forgetPassword(email: email);
  }


}