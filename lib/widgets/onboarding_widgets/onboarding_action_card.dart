import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/exit_no_connection/imaginemecontroller.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';

class OnboardingActionCard extends GetView<ImagineeMeController> {
  const OnboardingActionCard({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: w * 0.04,
        horizontal: w * 0.0,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(w * 0.04),
        border: Border.all(
          color: const Color(0xFFDCDCDC),
          width: w * 0.002,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Obx(
            () => _ActionButton(
              label: controller.isLoading.value ? AppText.loading : AppText.share,
              onTap: controller.isLoading.value ? () {} : controller.shareImage,
              imagePath: AppImages.share,
            ),
          ),
          _ActionButton(
            label: AppText.download,
            onTap: controller.downloadImage,
            imagePath: AppImages.download,
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String imagePath;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.imagePath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: w * 0.08),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              imagePath,
              width: w * 0.07,  // responsive icon size
              height: w * 0.07,
              fit: BoxFit.contain,
            ),
            SizedBox(height: w * 0.02),
            Text(
              label,
              style: AppTextStyles.light.copyWith(
                fontSize: w * 0.032, // responsive text
                color: const Color(0xFF2C2C2C),
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
