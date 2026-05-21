import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../model/show_model.dart';

// Controller untuk mengelola daftar favorit yang disimpan di Hive.
class FavoriteController extends GetxController {
  // Nama box Hive harus sama dengan yang dibuka di main.dart.
  static const String _boxName = 'favorites';

  // List favorit reaktif agar halaman favorit dan icon favorite otomatis update.
  final RxList<ShowModel> favorites = <ShowModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    // Saat controller dibuat, load data favorit dari penyimpanan lokal.
    _loadFavorites();
  }

  // Membaca semua data favorit dari Hive ke RxList.
  void _loadFavorites() {
    final box = Hive.box<ShowModel>(_boxName);
    favorites.assignAll(box.values.toList());
  }

  // Mengecek apakah show tertentu sudah ada di favorit.
  bool isFavorite(int showId) {
    return favorites.any((s) => s.id == showId);
  }

  // Menambah show ke favorit jika belum ada, atau menghapusnya jika sudah ada.
  Future<void> toggleFavorite(ShowModel show) async {
    final box = Hive.box<ShowModel>(_boxName);

    if (isFavorite(show.id)) {
      // Cari key Hive berdasarkan id show, karena Hive menyimpan data dengan key internal.
      final key = box.keys.firstWhere(
        (k) => box.get(k)?.id == show.id,
        orElse: () => null,
      );

      // Hapus dari Hive dan dari list reaktif.
      if (key != null) await box.delete(key);
      favorites.removeWhere((s) => s.id == show.id);

      // Beri feedback singkat kepada user.
      Get.snackbar(
        'Favorit',
        '${show.name} dihapus dari favorit',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    } else {
      // Simpan objek show ke Hive dan list reaktif.
      await box.add(show);
      favorites.add(show);

      Get.snackbar(
        'Favorit',
        '${show.name} ditambahkan ke favorit',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }
  }

  // Menghapus satu favorit berdasarkan id show.
  Future<void> removeFavorite(int showId) async {
    final box = Hive.box<ShowModel>(_boxName);

    // Ambil key Hive yang berisi show dengan id sesuai parameter.
    final key = box.keys.firstWhere(
      (k) => box.get(k)?.id == showId,
      orElse: () => null,
    );

    if (key != null) await box.delete(key);
    favorites.removeWhere((s) => s.id == showId);
  }

  // Menghapus seluruh favorit, dipakai saat logout.
  Future<void> clearAll() async {
    final box = Hive.box<ShowModel>(_boxName);
    await box.clear();
    favorites.clear();
  }
}
