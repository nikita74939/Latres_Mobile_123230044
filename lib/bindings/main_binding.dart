import 'package:get/get.dart';
import '../controller/auth_controller.dart';
import '../controller/home_controller.dart';
import '../controller/favorite_controller.dart';
import '../controller/navigation_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AuthController>(() => AuthController(), fenix: true);
    Get.lazyPut<NavigationController>(() => NavigationController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<FavoriteController>(() => FavoriteController(), fenix: true);
  }
}
