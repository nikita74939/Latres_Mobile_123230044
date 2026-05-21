import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/auth_controller.dart';

// Halaman login menggunakan StatefulWidget karena punya TextEditingController.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // AuthController dipakai untuk menjalankan proses login.
  final AuthController authController = Get.find<AuthController>();

  // Controller input username.
  final TextEditingController usernameCtrl = TextEditingController();

  // Controller input password.
  final TextEditingController passwordCtrl = TextEditingController();

  // State reaktif untuk menyembunyikan/menampilkan password.
  final RxBool obscure = true.obs;

  @override
  void dispose() {
    // TextEditingController harus dibersihkan agar tidak memory leak.
    usernameCtrl.dispose();
    passwordCtrl.dispose();
    super.dispose();
  }

  // Validasi input lalu memanggil AuthController.login.
  Future<void> _handleLogin() async {
    // Cegah login jika salah satu input kosong.
    if (usernameCtrl.text.trim().isEmpty || passwordCtrl.text.trim().isEmpty) {
      Get.snackbar(
        'Peringatan',
        'Username dan password tidak boleh kosong',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // AuthController mengembalikan true jika username dan password valid.
    final success = await authController.login(
      usernameCtrl.text,
      passwordCtrl.text,
    );

    // Jika validasi controller gagal, tampilkan pesan error.
    if (!success) {
      Get.snackbar(
        'Login Gagal',
        'Username/password minimal 3 karakter',
        backgroundColor: const Color(0xFFE50914),
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      // SafeArea menjaga konten agar tidak tertutup notch/status bar.
      body: SafeArea(
        child: Center(
          // SingleChildScrollView mencegah overflow saat keyboard muncul.
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo sederhana aplikasi.
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE50914),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.tv_rounded,
                      color: Colors.white, size: 48),
                ),
                const SizedBox(height: 20),
                const Text(
                  'NontonSkuy!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Masuk untuk melanjutkan',
                  style: TextStyle(color: Colors.grey[500], fontSize: 14),
                ),
                const SizedBox(height: 40),

                // Field input username.
                TextField(
                  controller: usernameCtrl,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Username',
                    hintStyle: TextStyle(color: Colors.grey[600]),
                    prefixIcon:
                        Icon(Icons.person_outline, color: Colors.grey[500]),
                    filled: true,
                    fillColor: const Color(0xFF2A2A2A),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFE50914)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Field input password dibungkus Obx agar icon visibility ikut berubah.
                Obx(() => TextField(
                      controller: passwordCtrl,
                      obscureText: obscure.value,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Password',
                        hintStyle: TextStyle(color: Colors.grey[600]),
                        prefixIcon:
                            Icon(Icons.lock_outline, color: Colors.grey[500]),
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscure.value
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey[500],
                          ),
                          // Toggle nilai obscure untuk show/hide password.
                          onPressed: () => obscure.value = !obscure.value,
                        ),
                        filled: true,
                        fillColor: const Color(0xFF2A2A2A),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              const BorderSide(color: Color(0xFFE50914)),
                        ),
                      ),
                    )),
                const SizedBox(height: 24),

                // Tombol login menjalankan validasi dan proses login.
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _handleLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE50914),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Login',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Gunakan username & password minimal 3 karakter',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
