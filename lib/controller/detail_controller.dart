import 'package:get/get.dart';
import '../model/show_model.dart';
import '../service/show_service.dart';

// Controller untuk halaman detail show.
class DetailController extends GetxController {
  // Service untuk mengambil detail show dari API.
  final ShowService _showService = ShowService();

  // Detail show dibuat nullable karena data belum tersedia saat halaman pertama tampil.
  final Rx<ShowModel?> show = Rx<ShowModel?>(null);

  // State loading untuk menampilkan indikator loading di halaman detail.
  final RxBool isLoading = false.obs;

  // Pesan error jika pengambilan detail gagal.
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // ID show dikirim dari halaman Home/Favorite lewat Get.arguments.
    final args = Get.arguments;

    // Detail hanya diambil jika argument yang diterima adalah int.
    if (args != null && args is int) {
      fetchDetail(args);
    }
  }

  // Mengambil detail show berdasarkan id.
  Future<void> fetchDetail(int id) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final data = await _showService.fetchShowDetail(id);
      show.value = data;
    } catch (e) {
      errorMessage.value = 'Gagal memuat detail: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }
}
