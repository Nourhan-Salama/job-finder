import 'package:job_finder_n/Features/Authentication/Domain/Entities/user.dart';
import 'package:job_finder_n/Features/Authentication/Domain/repositories/auth-repository.dart';

class GetCurrentUserUsecase{
  final AuthRepository repository;
  GetCurrentUserUsecase(this.repository);

  Future <User?> call()async
  {
    return await repository.getCurrentUser();
  }
}