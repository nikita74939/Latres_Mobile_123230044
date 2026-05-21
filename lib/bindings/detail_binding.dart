import 'package:get/get.dart';
import '../controller/detail_controller.dart';

// Binding untuk menyediakan DetailController saat route detail dibuka.
class DetailBinding extends Bindings {
  @override
  void dependencies() {
    // lazyPut berarti controller baru dibuat ketika pertama kali dipakai.
    Get.lazyPut<DetailController>(() => DetailController());
  }
}
