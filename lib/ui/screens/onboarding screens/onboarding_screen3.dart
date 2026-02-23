import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/onboarding_controller/onboarding_controller.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/widgets/onboarding_widgets/onboarding_action_card.dart';

class OnboardingScreen3 extends StatelessWidget {
  OnboardingScreen3({super.key});

  final controller = Get.put(OnboardingController());

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    return Column(
      children: [
        const SizedBox(height: 0),

        /// IMAGE + CARD
        SizedBox(
          // height: h * 0.56,
          child: Stack(
            children: [
              Image.asset(
                AppImages.onboarding61,
                fit: BoxFit.cover,
                width: w,
              ),
              Positioned(
                top: h * 0.44,
                right: w * 0.16,
                child: SizedBox(
                  width: w * 0.68,
                  child: OnboardingActionCard(),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 40),

        /// TITLE
        Text(
          AppText.generatetext,
          textAlign: TextAlign.center,
          style: AppTextStyles.bold.copyWith(fontSize: w * 0.06),
        ),

        const SizedBox(height: 6),

        /// SUBTITLE
        Padding(
          padding: EdgeInsets.symmetric(horizontal: w * 0.1),
          child: Text(
            AppText.createtext,
            textAlign: TextAlign.center,
            style: AppTextStyles.regular.copyWith(fontSize: w * 0.035, height: 1.3),
          ),
        ),

        
      ],
    );
  }
}

