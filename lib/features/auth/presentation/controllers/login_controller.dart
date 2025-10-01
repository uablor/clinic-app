import 'package:get/get.dart';
import '../../data/repositories/auth_repository_impl.dart';

class LoginController extends GetxController {
  final AuthRepositoryImpl repository;

  LoginController({required this.repository});

  var isLoading = false.obs;

  Future<void> login(String email, String password) async {
    isLoading.value = true;
    try {
      final result = await repository.login(email, password);
      if(result) {
        Get.offAllNamed('/home');
      }
    } finally {
      isLoading.value = false;
    }
  }
}
