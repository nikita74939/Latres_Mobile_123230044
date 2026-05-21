import 'package:get/get.dart';
import '../controller/auth_controller.dart';

// Binding untuk menyediakan AuthController di halaman login dan awal aplikasi.
class AuthBinding extends Bindings {
  @override
  void dependencies() {
    // AuthController dibuat saat dibutuhkan oleh halaman atau route.
    Get.lazyPut<AuthController>(() => AuthController());
  }
}
