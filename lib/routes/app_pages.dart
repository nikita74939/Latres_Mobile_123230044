import 'package:get/get.dart';
import '../bindings/auth_binding.dart';
import '../bindings/main_binding.dart';
import '../bindings/detail_binding.dart';
import '../view/pages/login_page.dart';
import '../view/pages/main_page.dart';
import '../view/pages/detail_page.dart';
import 'app_routes.dart';

// AppPages menghubungkan nama route dengan widget halaman dan binding-nya.
class AppPages {
  // routes dipakai oleh GetMaterialApp pada main.dart.
  static final routes = [
    // Route login memakai AuthBinding agar AuthController tersedia.
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
      binding: AuthBinding(),
    ),
    // Route main memakai MainBinding untuk controller home, favorite, dan navigation.
    GetPage(
      name: AppRoutes.main,
      page: () => const MainPage(),
      binding: MainBinding(),
    ),
    // Route detail memakai DetailBinding agar detail controller dibuat saat halaman dibuka.
    GetPage(
      name: AppRoutes.detail,
      page: () => const DetailPage(),
      binding: DetailBinding(),
    ),
  ];
}
