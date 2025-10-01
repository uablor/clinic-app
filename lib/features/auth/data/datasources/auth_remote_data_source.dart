import '../../../../core/network/api_client.dart';

class AuthRemoteDataSource {
  final ApiClient _apiClient = ApiClient();

  Future<bool> login(String email, String password) async {
    final response = await _apiClient.post('/login', {
      'email': email,
      'password': password,
    });

    if (response.statusCode == 200) {
      // สมมติ API คืน { "success": true, "token": "..." }
      final success = response.data['success'] as bool;
      final token = response.data['token'] as String?;

      // save token ไว้ local storage หรือ GetStorage ถ้าต้องการ
      return success;
    } else {
      throw Exception('Login failed with status code: ${response.statusCode}');
    }
  }
}
