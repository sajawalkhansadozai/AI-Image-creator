import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/exit_no_connection/imaginemecontroller.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';


class ActionButtonsWidget extends GetView<ImagineeMeController> {
  const ActionButtonsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Obx(() => _ActionButton(
              
              label: controller.isLoading.value ? AppText.loading: AppText.share,
              onTap: controller.isLoading.value
                  ? () {}
                  : () => controller.shareImage(),
                   imagePath:AppImages.share,
            )),
        _ActionButton(  
          label: AppText.gallery,
          onTap: () => controller.addToGallery(),
          imagePath: AppImages.plus,
        ),

        _ActionButton(   
          label: AppText.download,
          onTap: () => controller.downloadImage(),
          imagePath: AppImages.download,
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final String imagePath;   // <-- image file
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.imagePath,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            imagePath,
            width: 24,
            height: 24,
            fit: BoxFit.contain,
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.only(bottom: 10.0),
            child: Text(
              label,
              style:AppTextStyles.light.copyWith(
                 fontSize: 12,
                color: Color(0xFF2C2C2C),
                fontWeight: FontWeight.w400,
              ),
             
            ),
          ),
        ],
      ),
    );
  }
}
