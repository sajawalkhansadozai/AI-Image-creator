import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/utils/dimensions.dart';
import '../../../controller/upload_image/upload_image.controller.dart';

class CenterPopup {
  static void show(BuildContext context, {required String text}) {
    final controller = Get.put(UploadImageController());
    controller.startProgressAnimation();

    // Use Get.dialog instead of showDialog
    Get.dialog(
      Center(
        child: _GradientProgressPopup(text: text),
      ),
      barrierDismissible: false,
    );
  }
}

class _GradientProgressPopup extends StatelessWidget {
  final String text;
  _GradientProgressPopup({required this.text});

  final controller = Get.find<UploadImageController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 77, horizontal: 42),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.whitishColor,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.greyColor, width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Analyzing Uploads for\nClarity",
            textAlign: TextAlign.center,
            style: AppTextStyles.semiBold.copyWith(
              fontSize: Dimensions.fontSizeExtraLarge,
              color: AppColors.blackColor,
              decoration: TextDecoration.none,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            text,
            textAlign: TextAlign.center,
            style: AppTextStyles.regular.copyWith(
              fontSize: Dimensions.fontSizeDefault,
              color: AppColors.darkGeryTextColor,
              decoration: TextDecoration.none,
            ),
          ),
          const SizedBox(height: 32),

          // Animated Gradient Progress Bar
          Obx(() {
            return Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: 6,
                  decoration: BoxDecoration(
                    color: const Color(0xffEFEFEF),
                    borderRadius: BorderRadius.circular(3),
                    border: Border.all(
                      width: 1,
                      color: AppColors.greyColor,
                    ),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width * 0.9 *
                      controller.progress.value,
                  height: 6,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF8A45FF),
                        Color(0xFFFF7EB3),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}
