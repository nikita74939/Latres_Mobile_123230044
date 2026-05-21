import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/home_controller.dart';
import '../widgets/show_card.dart';
import '../../routes/app_routes.dart';

// Halaman beranda untuk menampilkan daftar TV show dari API.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengambil HomeController yang dibuat oleh MainBinding.
    final HomeController controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: const Color(0xFF141414),
      appBar: AppBar(
        backgroundColor: const Color(0xFF141414),
        elevation: 0,
        title: const Text(
          'Skuy Nonton!',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            // Tombol refresh mengambil ulang data dari API.
            onPressed: controller.fetchShows,
          ),
        ],
      ),
      // Obx memantau state controller: loading, error, dan daftar show.
      body: Obx(() {
        // Tampilkan loading saat request API sedang berjalan.
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFE50914)),
          );
        }

        // Jika ada error, tampilkan pesan dan tombol coba lagi.
        if (controller.errorMessage.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, color: Colors.red, size: 48),
                const SizedBox(height: 12),
                Text(
                  controller.errorMessage.value,
                  style: const TextStyle(color: Colors.white70),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  // Menjalankan ulang fetchShows saat user ingin mencoba lagi.
                  onPressed: controller.fetchShows,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE50914),
                  ),
                  child: const Text('Coba Lagi'),
                ),
              ],
            ),
          );
        }

        // State kosong jika API berhasil tetapi tidak ada data.
        if (controller.shows.isEmpty) {
          return const Center(
            child:
                Text('Tidak ada data', style: TextStyle(color: Colors.white70)),
          );
        }

        // GridView cocok untuk daftar poster yang jumlahnya banyak.
        return GridView.builder(
          padding: const EdgeInsets.all(12),
          // Dua kolom poster dengan jarak antar item.
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.65,
          ),
          itemCount: controller.shows.length,
          itemBuilder: (context, index) {
            // Ambil show berdasarkan index dari list reaktif.
            final show = controller.shows[index];
            return ShowCard(
              show: show,
              // Kirim id show sebagai argument ke halaman detail.
              onTap: () => Get.toNamed(
                AppRoutes.detail,
                arguments: show.id,
              ),
            );
          },
        );
      }),
    );
  }
}
