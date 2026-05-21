import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'model/show_model.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';
import 'bindings/auth_binding.dart';

// Fungsi main adalah titik awal aplikasi Flutter.
void main() async {
  // Memastikan engine Flutter siap sebelum menjalankan kode async seperti Hive.
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Hive agar aplikasi bisa menyimpan data lokal.
  await Hive.initFlutter();

  // Mendaftarkan adapter ShowModel supaya Hive tahu cara menyimpan objek show.
  Hive.registerAdapter(ShowModelAdapter());

  // Membuka box bernama favorites untuk menyimpan daftar show favorit.
  await Hive.openBox<ShowModel>('favorites');

  // Menjalankan widget utama aplikasi.
  runApp(const MyApp());
}

// Widget root yang mengatur tema, route awal, dan dependency awal.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // GetMaterialApp dipakai karena project ini menggunakan GetX untuk routing dan state.
    return GetMaterialApp(
      title: 'NontonSkuy!',
      debugShowCheckedModeBanner: false,
      // Tema global aplikasi, termasuk warna gelap dan warna aksen merah.
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE50914),
          surface: Color(0xFF141414),
        ),
        scaffoldBackgroundColor: const Color(0xFF141414),
        fontFamily: 'Roboto',
      ),
      // Route pertama yang dibuka saat aplikasi dijalankan.
      initialRoute: AppRoutes.login,
      // Semua daftar halaman GetX diambil dari AppPages.
      getPages: AppPages.routes,
      // Binding awal untuk menyediakan AuthController.
      initialBinding: AuthBinding(),
    );
  }
}
