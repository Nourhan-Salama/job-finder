import 'package:job_finder_n/Features/Authentication/Domain/repositories/auth-repository.dart';

class IsLoggedIn{
  final AuthRepository repository;
  IsLoggedIn(this.repository);

  Future<bool> call() async {
    return await repository.isLoggedIn();
  }
}