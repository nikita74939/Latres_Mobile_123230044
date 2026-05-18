import 'package:get/get.dart';
import '../model/show_model.dart';
import '../service/show_service.dart';

class HomeController extends GetxController {
  final ShowService _showService = ShowService();

  final RxList<ShowModel> shows = <ShowModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchShows();
  }

  Future<void> fetchShows() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final data = await _showService.fetchShows();
      shows.assignAll(data);
    } catch (e) {
      errorMessage.value = 'Gagal memuat data: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }
}
