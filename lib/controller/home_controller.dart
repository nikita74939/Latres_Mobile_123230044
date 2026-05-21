import 'package:get/get.dart';
import '../model/show_model.dart';
import '../service/show_service.dart';

// Controller untuk halaman Home, bertugas mengambil dan menyimpan daftar show.
class HomeController extends GetxController {
  // Service dipisah dari controller agar kode request API lebih rapi dan mudah dipakai ulang.
  final ShowService _showService = ShowService();

  // List show yang reaktif; perubahan data otomatis terbaca oleh Obx di UI.
  final RxList<ShowModel> shows = <ShowModel>[].obs;

  // Menandai apakah data sedang dimuat.
  final RxBool isLoading = false.obs;

  // Menyimpan pesan error jika request API gagal.
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    // Saat controller pertama dibuat, langsung ambil data show.
    fetchShows();
  }

  // Mengambil daftar show dari service dan memasukkannya ke state.
  Future<void> fetchShows() async {
    try {
      // Mulai loading dan bersihkan error lama.
      isLoading.value = true;
      errorMessage.value = '';

      // Menunggu response API dari ShowService.
      final data = await _showService.fetchShows();

      // assignAll mengganti seluruh isi list reaktif dengan data baru.
      shows.assignAll(data);
    } catch (e) {
      // Jika terjadi error, simpan pesan agar UI bisa menampilkannya.
      errorMessage.value = 'Gagal memuat data: ${e.toString()}';
    } finally {
      // finally selalu jalan, baik request sukses maupun gagal.
      isLoading.value = false;
    }
  }
}
