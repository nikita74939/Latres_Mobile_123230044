import 'package:get/get.dart';

// Controller ini menyimpan index halaman yang sedang aktif di BottomNavigationBar.
class NavigationController extends GetxController {
  // RxInt membuat nilai index reaktif, sehingga UI otomatis rebuild saat berubah.
  final RxInt currentIndex = 0.obs;

  // Dipanggil saat user menekan item bottom navigation.
  void changePage(int index) {
    currentIndex.value = index;
  }
}
