import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../routes/app_routes.dart';
import 'favorite_controller.dart';

// Controller untuk login, logout, dan pengecekan sesi user.
class AuthController extends GetxController {
  // Key untuk menyimpan status login di SharedPreferences.
  static const _keyLoggedIn = 'isLoggedIn';

  // Key untuk menyimpan username di SharedPreferences.
  static const _keyUsername = 'username';

  // Status login reaktif agar UI bisa menyesuaikan jika diperlukan.
  final RxBool isLoggedIn = false.obs;

  // Username aktif yang ditampilkan pada halaman profil.
  final RxString username = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Saat controller dibuat, cek apakah user masih punya sesi login.
    _checkSession();
  }

  // Mengecek data sesi dari SharedPreferences.
  Future<void> _checkSession() async {
    final prefs = await SharedPreferences.getInstance();
    final loggedIn = prefs.getBool(_keyLoggedIn) ?? false;

    if (loggedIn) {
      // Jika pernah login, isi state lalu arahkan ke halaman utama.
      username.value = prefs.getString(_keyUsername) ?? '';
      isLoggedIn.value = true;
      if (Get.currentRoute != AppRoutes.main) {
        Get.offAllNamed(AppRoutes.main);
      }
    }
  }

  // Login sederhana: user dan password valid jika minimal 3 karakter.
  Future<bool> login(String user, String pass) async {
    if (user.trim().length >= 3 && pass.trim().length >= 3) {
      final prefs = await SharedPreferences.getInstance();

      // Simpan sesi login agar user tetap login saat aplikasi dibuka lagi.
      await prefs.setBool(_keyLoggedIn, true);
      await prefs.setString(_keyUsername, user.trim());

      // Update state reaktif.
      username.value = user.trim();
      isLoggedIn.value = true;

      // Hapus stack route lama dan pindah ke halaman utama.
      Get.offAllNamed(AppRoutes.main);
      return true;
    }

    // false dipakai LoginPage untuk menampilkan pesan gagal.
    return false;
  }

  // Logout user dan bersihkan data sesi.
  Future<void> logout() async {
    // Bersihkan favorit sebelum logout agar data user sebelumnya tidak terbawa.
    if (Get.isRegistered<FavoriteController>()) {
      await Get.find<FavoriteController>().clearAll();
    }

    final prefs = await SharedPreferences.getInstance();

    // Hapus data sesi dari penyimpanan lokal.
    await prefs.setBool(_keyLoggedIn, false);
    await prefs.remove(_keyUsername);

    // Reset state controller.
    isLoggedIn.value = false;
    username.value = '';

    // Kembali ke halaman login dan hapus stack halaman sebelumnya.
    Get.offAllNamed(AppRoutes.login);
  }
}
