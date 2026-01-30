import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  AuthRepositoryImpl(this.remote);
  @override
  Future<bool> signIn(String phone) => remote.signIn(phone);
  @override
  Future<bool> verifyCode(String phone, String code) async => true;
}
