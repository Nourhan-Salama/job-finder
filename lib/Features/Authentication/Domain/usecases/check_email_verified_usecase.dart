
import 'package:job_finder_n/Features/Authentication/Domain/repositories/auth-repository.dart';

class CheckEmailVerifiedUsecase {
  final AuthRepository repository;
  CheckEmailVerifiedUsecase(this.repository);

  Future<bool> call({required String email}) async {
    return await repository.checkEmailVerified(email: email);
  }
}