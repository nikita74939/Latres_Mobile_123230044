import 'package:get/get.dart';
import '../controller/auth_controller.dart';
import '../controller/home_controller.dart';
import '../controller/favorite_controller.dart';
import '../controller/navigation_controller.dart';

// Binding menentukan controller apa saja yang dibuat untuk route MainPage.
class MainBinding extends Bindings {
  @override
  void dependencies() {
    // fenix true membuat controller bisa dibuat ulang jika pernah dihapus oleh GetX.
    Get.lazyPut<AuthController>(() => AuthController(), fenix: true);

    // Controller untuk mengatur tab bottom navigation.
    Get.lazyPut<NavigationController>(() => NavigationController());

    // Controller untuk data halaman home.
    Get.lazyPut<HomeController>(() => HomeController());

    // Controller favorit dibuat ulang otomatis jika dibutuhkan kembali.
    Get.lazyPut<FavoriteController>(() => FavoriteController(), fenix: true);
  }
}
