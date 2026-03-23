import 'package:get/get.dart';

class MainController extends GetxController {
  final _currentIndex = 0.obs;
  int get currentIndex => _currentIndex.value;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is int) {
      _currentIndex.value = Get.arguments;
    }
  }

  void changeTabIndex(int index) {
    _currentIndex.value = index;
  }
}
