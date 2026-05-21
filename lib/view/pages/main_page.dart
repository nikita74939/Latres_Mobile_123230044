import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/navigation_controller.dart';
import 'home_page.dart';
import 'favorite_page.dart';
import 'profile_page.dart';

// Halaman utama setelah login, berisi tiga tab: Home, Favorit, dan Profil.
class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mengambil NavigationController yang sudah didaftarkan di MainBinding.
    final NavigationController navController = Get.find<NavigationController>();

    // Daftar halaman sesuai urutan item BottomNavigationBar.
    const List<Widget> pages = [
      HomePage(),
      FavoritePage(),
      ProfilePage(),
    ];

    // Obx membuat Scaffold rebuild saat currentIndex berubah.
    return Obx(() => Scaffold(
          backgroundColor: const Color(0xFF141414),
          // Body menampilkan halaman sesuai index tab yang aktif.
          body: pages[navController.currentIndex.value],
          // BottomNavigationBar untuk berpindah antar halaman utama.
          bottomNavigationBar: Obx(() => BottomNavigationBar(
                currentIndex: navController.currentIndex.value,
                // Ketika item ditekan, index disimpan di NavigationController.
                onTap: navController.changePage,
                backgroundColor: const Color(0xFF1E1E1E),
                selectedItemColor: const Color(0xFFE50914),
                unselectedItemColor: Colors.grey[600],
                type: BottomNavigationBarType.fixed,
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.home_outlined),
                    activeIcon: Icon(Icons.home_rounded),
                    label: 'Beranda',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.favorite_outline),
                    activeIcon: Icon(Icons.favorite),
                    label: 'Favorit',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.person_outline),
                    activeIcon: Icon(Icons.person),
                    label: 'Profil',
                  ),
                ],
              )),
        ));
  }
}
