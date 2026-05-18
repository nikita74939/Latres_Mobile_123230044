import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../routes/app_routes.dart';
import 'favorite_controller.dart';

class AuthController extends GetxController {
  static const _keyLoggedIn = 'isLoggedIn';
  static const _keyUsername = 'username';

  final RxBool isLoggedIn = false.obs;
  final RxString username = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _checkSession();
  }

  Future<void> _checkSession() async {
    final prefs = await SharedPreferences.getInstance();
    final loggedIn = prefs.getBool(_keyLoggedIn) ?? false;
    if (loggedIn) {
      username.value = prefs.getString(_keyUsername) ?? '';
      isLoggedIn.value = true;
      if (Get.currentRoute != AppRoutes.main) {
        Get.offAllNamed(AppRoutes.main);
      }
    }
  }

  Future<bool> login(String user, String pass) async {
    if (user.trim().length >= 3 && pass.trim().length >= 3) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_keyLoggedIn, true);
      await prefs.setString(_keyUsername, user.trim());
      username.value = user.trim();
      isLoggedIn.value = true;
      Get.offAllNamed(AppRoutes.main);
      return true;
    }
    return false;
  }

  Future<void> logout() async {
    // Bersihkan favorit sebelum logout
    if (Get.isRegistered<FavoriteController>()) {
      await Get.find<FavoriteController>().clearAll();
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyLoggedIn, false);
    await prefs.remove(_keyUsername);
    isLoggedIn.value = false;
    username.value = '';
    Get.offAllNamed(AppRoutes.login);
  }
}