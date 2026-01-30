abstract class AuthRepository {
  Future<bool> signIn(String phone);
  Future<bool> verifyCode(String phone, String code);
}
