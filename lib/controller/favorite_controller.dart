import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../model/show_model.dart';

class FavoriteController extends GetxController {
  static const String _boxName = 'favorites';

  final RxList<ShowModel> favorites = <ShowModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadFavorites();
  }

  void _loadFavorites() {
    final box = Hive.box<ShowModel>(_boxName);
    favorites.assignAll(box.values.toList());
  }

  bool isFavorite(int showId) {
    return favorites.any((s) => s.id == showId);
  }

  Future<void> toggleFavorite(ShowModel show) async {
    final box = Hive.box<ShowModel>(_boxName);
    if (isFavorite(show.id)) {
      final key = box.keys.firstWhere(
        (k) => box.get(k)?.id == show.id,
        orElse: () => null,
      );
      if (key != null) await box.delete(key);
      favorites.removeWhere((s) => s.id == show.id);
      Get.snackbar(
        'Favorit',
        '${show.name} dihapus dari favorit',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    } else {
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

  Future<void> removeFavorite(int showId) async {
    final box = Hive.box<ShowModel>(_boxName);
    final key = box.keys.firstWhere(
      (k) => box.get(k)?.id == showId,
      orElse: () => null,
    );
    if (key != null) await box.delete(key);
    favorites.removeWhere((s) => s.id == showId);
  }

  Future<void> clearAll() async {
    final box = Hive.box<ShowModel>(_boxName);
    await box.clear();
    favorites.clear();
  }
}