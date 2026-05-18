import 'package:get/get.dart';
import '../bindings/auth_binding.dart';
import '../bindings/main_binding.dart';
import '../bindings/detail_binding.dart';
import '../view/pages/login_page.dart';
import '../view/pages/main_page.dart';
import '../view/pages/detail_page.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.main,
      page: () => const MainPage(),
      binding: MainBinding(),
    ),
    GetPage(
      name: AppRoutes.detail,
      page: () => const DetailPage(),
      binding: DetailBinding(),
    ),
  ];
}
