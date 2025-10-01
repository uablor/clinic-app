import 'package:get/get.dart';
import '../features/auth/presentation/pages/login_page.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: Routes.SPLASH,
      page: () => const LoginPage(),
    ),
  ];
}
