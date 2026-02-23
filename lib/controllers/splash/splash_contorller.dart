import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/ui/screens/onboarding%20screens/onboarding_welcome.dart';
import 'dart:async';


class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    startSplashTimer();
  }

  void startSplashTimer() {
    Timer(const Duration(seconds: 10), () {
      // Navigate to the next screen after 10 seconds
      Get.off(() => OnboardingWelcomeScreen());
    });
  }
}


