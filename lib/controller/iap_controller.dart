import 'package:get/get.dart';

class IapController extends GetxController {
  RxBool isSwitchMode = true.obs; //for switch selection mode
  RxInt isSelected = 0.obs; // 0 = weekly , 1 = annual
  void toggleSwitchMode() {
    isSwitchMode.value = !isSwitchMode.value;
  }

  void selectPlan(int index) {
    isSelected.value = index;
  }
}
