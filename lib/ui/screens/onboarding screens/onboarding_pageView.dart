// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:imagine_me/controllers/onboarding_controller/onboarding_controller.dart';
// import 'package:imagine_me/utils/app_routes.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// import 'onboarding_screen1.dart';
// import 'onboarding_screen2.dart';
// import 'onboarding_screen3.dart';

// class OnboardingPageView extends StatelessWidget {
//   OnboardingPageView({super.key});

//   final controller = Get.put(OnboardingController(), permanent: true);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             /// ===== SKIP BUTTON =====
//             Obx(
//               () => controller.currentIndex.value == 2
//                   ? const SizedBox(height: 40)
//                   : Align(
//                       alignment: Alignment.centerRight,
//                       child: TextButton(
//                         onPressed: controller.skip,
//                         child: const Text(
//                           "Skip",
//                           style: TextStyle(color: Colors.black),
//                         ),
//                       ),
//                     ),
//             ),

//             /// ===== PAGE VIEW =====
//             Expanded(
//               child: PageView(
//                 controller: controller.pageController,
//                 onPageChanged: controller.onPageChanged,
//                 children: [
//                   OnboardingScreen1(),
//                   OnboardingScreen2(),
//                   OnboardingScreen3(),
//                 ],
//               ),
//             ),

//             /// ===== INDICATOR =====
//             SmoothPageIndicator(
//               controller: controller.pageController,
//               count: 3,
//               effect: SlideEffect(
//                 dotHeight: 6,
//                 dotWidth: 6,
//                 spacing: 6,
//                 activeDotColor: const Color(0xFF7D2DFE),
//                 dotColor: const Color(0xFFDCDCDC),
//               ),
//             ),

//             const SizedBox(height: 20),

//             /// ===== BUTTON =====
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20),
//               child: Obx(
//                 () => ElevatedButton(
//                   onPressed: () {
//                     if (controller.currentIndex.value == 2) {
//                       Get.offAllNamed(AppRoutes.iapScreen);
//                     } else {
//                       controller.nextPage();
//                     }
//                   },
//                   style: ElevatedButton.styleFrom(
//                     minimumSize: const Size(double.infinity, 50),
//                     backgroundColor: const Color(0xFF7D2DFE),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(14),
//                     ),
//                   ),
//                   child: Text(
//                     controller.currentIndex.value == 2
//                         ? "Get Started"
//                         : "Next",
//                   ),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 25),
//           ],
//         ),
//       ),
//     );
//   }
// }
