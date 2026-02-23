import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UploadImageController extends GetxController
    with SingleGetTickerProviderMixin {
  late AnimationController animationController;
  late Animation<double> animation;
  RxDouble progress = 0.0.obs;

  void startProgressAnimation({int duration = 5}) {
    animationController =
        AnimationController(vsync: this, duration: Duration(seconds: duration));

    animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    )..addListener(() {
      progress.value = animation.value;
    });

    animation.addStatusListener((status) async {
      if (status == AnimationStatus.completed) {
        // Wait a tiny moment to ensure UI rebuild
        await Future.delayed(const Duration(milliseconds: 100));
        if (Get.isDialogOpen ?? false) {
          Get.back(); // closes the popup
        }
      }
    });

    animationController.forward();
  }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}
