import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource = AuthRemoteDataSource();

  @override
  Future<bool> login(String email, String password) async {
    try {
      final result = await _remoteDataSource.login(email, password);
      return result; // true หรือ false ขึ้นกับ API response
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  @override
  Future<void> logout() async {
    // เรียก API logout หรือ clear token
  }
}
