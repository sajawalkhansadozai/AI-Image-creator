import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:imagine_me/controllers/onboarding_controller/onboarding_controller.dart';
import 'package:imagine_me/ui/screens/onboarding screens/onboarding_screen2.dart';
import 'package:imagine_me/ui/screens/onboarding screens/onboarding_screen3.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_routes.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/widgets/onboarding_widgets/customprimary_button.dart';

class OnboardingScreen1 extends StatelessWidget {
  OnboardingScreen1({super.key});

  final OnboardingController controller =
      Get.put(OnboardingController(), permanent: true);

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [

            /// ===== PAGE VIEW =====
            Expanded(
              child: PageView(
                controller: controller.pageController,
                onPageChanged: controller.onPageChanged,
                children: [

                  /// ================= PAGE 1 =================
                  Column(
                    children: [
                      const SizedBox(height: 16),

                      /// IMAGE (HEIGHT CONSTRAINED)
                      SizedBox(
                        height: screenHeight * 0.58, 
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Image.asset(
                            AppImages.completeimage,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      Text(
                        AppText.insecond,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bold.copyWith(
                          fontSize: 24,
                          height: 1.2,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 26),
                        child: Text(
                          AppText.newversion,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.regular.copyWith(
                            fontSize: 12,
                            color: const Color(0xFF2C2C2C),
                          ),
                        ),
                      ),
                    ],
                  ),

                  /// ================= PAGE 2 =================
                  OnboardingScreen2(),

                  /// ================= PAGE 3 =================
                  OnboardingScreen3(),
                ],
              ),
            ),

            /// ===== INDICATOR =====
          SmoothPageIndicator(
  controller: controller.pageController,
  count: 3,
  effect: CustomizableEffect(
    activeDotDecoration: DotDecoration(
      width: 24,
      height: 8, // taller active dot
      color: Color(0xFF7D2DFE),
      borderRadius: BorderRadius.circular(10),
    ),
    dotDecoration: DotDecoration(
      width: 8,
      height: 8,
      color: Color(0xFFDCDCDC),
      borderRadius: BorderRadius.circular(10),
    ),
    spacing: 6,
  ),
),


            const SizedBox(height: 12),

            /// ===== NEXT / GET STARTED =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Obx(
                () => CustomPrimaryButton(
                  text: controller.currentIndex.value == 2
                      ? "Get Started"
                      : AppText.next,
                  onPressed: () {
                    if (controller.currentIndex.value == 2) {
                      Get.offAllNamed(AppRoutes.iapScreen);
                    } else {
                      controller.nextPage();
                    }
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
