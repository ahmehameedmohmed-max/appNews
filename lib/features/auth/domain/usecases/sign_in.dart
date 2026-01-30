import '../repositories/auth_repository.dart';

class SignIn {
  final AuthRepository repo;
  SignIn(this.repo);
  Future<bool> call(String phone) => repo.signIn(phone);
}
