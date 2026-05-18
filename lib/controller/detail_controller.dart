import 'package:get/get.dart';
import '../model/show_model.dart';
import '../service/show_service.dart';

class DetailController extends GetxController {
  final ShowService _showService = ShowService();

  final Rx<ShowModel?> show = Rx<ShowModel?>(null);
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args != null && args is int) {
      fetchDetail(args);
    }
  }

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
