import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';


class OnboardingController extends GetxController {
  var currentIndex = 0.obs; // Page indicator for screen 3
  var generatedImage = "assets/images/onboarding/onboardcenterimage.png".obs;

  var isDownloading = false.obs;
  var isSharing = false.obs;
//  =========page indicator==============
   final PageController pageController = PageController();

  void onPageChanged(int index) {
    currentIndex.value = index;
  }

  void nextPage() {
  if (currentIndex.value < 3) { // 4 pages: 0,1,2,3
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}

void skip() {
  pageController.jumpToPage(3); // go to last page
}

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
//  =======share data========== 
   void onShare() {
    isSharing.value = true;

    Future.delayed(Duration(seconds: 1), () {
      isSharing.value = false;
    });
  }
  // ================Exits the app================
  
   void exitApp() {
    SystemNavigator.pop();
  }

  void onDownload() {
    isDownloading.value = true;

    // TODO: Add download logic
    Future.delayed(Duration(seconds: 1), () {
      isDownloading.value = false;
    });
  }
 // =====images=================
var images = [
    "assets/images/onboarding/onboardingimage1.png",
    "assets/images/onboarding/onboardingimage2.png",
    "assets/images/onboarding/onboardingimage3.png",
    "assets/images/onboarding/onboardingimage4.png",
    "assets/images/onboarding/onboardingimage5.png",
    "assets/images/onboarding/onboardingimage6.png",
    "assets/images/onboarding/centerimage.png",
  ].obs;
// ========================== onboarding screen two ================
 var styles = [
    "assets/images/onboarding/style1.png",
    "assets/images/onboarding/style2.png",
    "assets/images/onboarding/style3.png",
    "assets/images/onboarding/style4.png",
    "assets/images/onboarding/style5.png",
    "assets/images/onboarding/style6.png",
    "assets/images/onboarding/style7.png",
    "assets/images/onboarding/style8.png",
    "assets/images/onboarding/style9.png",
    "assets/images/onboarding/style10.png",
    "assets/images/onboarding/style11.png",
    "assets/images/onboarding/style12.png",
    "assets/images/onboarding/style13.png",
    "assets/images/onboarding/style14.png",
    "assets/images/onboarding/style15.png",
    "assets/images/onboarding/style16.png",
    "assets/images/onboarding/style17.png",
    "assets/images/onboarding/style18.png",
    "assets/images/onboarding/style19.png",
    "assets/images/onboarding/style20.png",
    "assets/images/onboarding/style21.png",
    "assets/images/onboarding/style22.png",
    "assets/images/onboarding/style23.png",
    "assets/images/onboarding/style24.png",
    "assets/images/onboarding/style25.png",   
    "assets/images/onboarding/style26.png",
    "assets/images/onboarding/style27.png",
    "assets/images/onboarding/style28.png",
    "assets/images/onboarding/style29.png",
    "assets/images/onboarding/style30.png",
    

  ].obs;


}