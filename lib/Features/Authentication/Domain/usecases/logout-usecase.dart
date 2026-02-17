import 'package:job_finder_n/Features/Authentication/Domain/repositories/auth-repository.dart';

class LogoutUsecase{
  final AuthRepository repository;
  LogoutUsecase(this.repository);

  Future<void> call() async {
    return await repository.logout();
  }
}