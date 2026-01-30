import '../repositories/auth_repository.dart';

class VerifyCode {
  final AuthRepository repo;
  VerifyCode(this.repo);
  Future<bool> call(String phone, String code) => repo.verifyCode(phone, code);
}
