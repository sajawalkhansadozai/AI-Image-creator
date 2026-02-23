import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';                             
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/controllers/onboarding_controller/onboarding_controller.dart';

class OnboardingScreen2 extends StatelessWidget {
  OnboardingScreen2({super.key});

  final controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Column(
      children: [

        /// IMAGE
        SizedBox(
          height: screenHeight * 0.59,
          width: double.infinity, // constrain height
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 0),
            child: Image.asset(
              AppImages.gridimage,
              fit: BoxFit.cover,
            ),
          ),
        ),

        const SizedBox(height: 16),

        /// BOTTOM CONTENT
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: screenHeight * 0.01,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppText.pickyourstyle,
                textAlign: TextAlign.center,
                style: AppTextStyles.bold.copyWith(
                  fontSize: screenHeight * 0.03,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
              SizedBox(height: screenHeight * 0.01),

              Text(
                AppText.fromsuperhero,
                textAlign: TextAlign.center,
                style: AppTextStyles.regular.copyWith(
                  color: const Color(0xFF2C2C2C),
                  fontSize: screenHeight * 0.015,
                ),
              ),
              SizedBox(height: screenHeight * 0.02),

              /// NEXT BUTTON
              // CustomPrimaryButton(
              //   text: AppText.next,
              //   onPressed: () {
              //     controller.nextPage(); // Use PageView controller
              //   },
              // ),
            ],
          ),
        ),
      ],
    );
  }
}
