import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:imagine_me/controller/gallery_controller.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/utils/dimensions.dart';

Widget customDeleteButton({
  required String text,
  required VoidCallback onTap,
  required double height,
  required double width,
  required String iconImage,
  Widget? child,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimensions.RADIUS_LARGE + 1),
        color: AppColors.deepRedColor,
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              iconImage,
              height: 24,
              width: 24,
              color: AppColors.whiteColor,
            ),
            SizedBox(width: width * 0.01),
            Text(
              text,
              style: AppTextStyles.bold.copyWith(
                fontSize: Dimensions.fontSizeLarge,
                color: AppColors.whiteColor,
              ),
            ),
            SizedBox(width: 5),
            ?child,
          ],
        ),
      ),
    ),
  );
}

class GalleryDeleteButton extends StatelessWidget {
  final GalleryController controller;
  final double height;
  final double width;
  final VoidCallback onDeleteButtonPressed;
  const GalleryDeleteButton({
    super.key,
    required this.controller,
    required this.height,
    required this.width,
    required this.onDeleteButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final count = controller.selectedItems.length;
      //delete btn
      if (!controller.isSelectionMode.value) return SizedBox.shrink();
      return IgnorePointer(
        ignoring: count == 0 ? true : false,
        child: Opacity(
          opacity: count >= 1 ? 1 : 0.5,
          child: customDeleteButton(
            width: width * 0.9,
            height: height * 0.056,
            iconImage: AppImages.deleteIcon,
            text: AppText.deleteText,
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(AppText.deleteText),
                  content: Text("Are you sure you want to delete?"),
                  actions: [
                    ElevatedButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Text(
                        AppText.cancelText,
                        style: AppTextStyles.regular.copyWith(
                          color: AppColors.deepRedColor,
                        ),
                      ),
                    ),
                    ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(
                          AppColors.deepRedColor,
                        ),
                      ),
                      onPressed: onDeleteButtonPressed,
                      child: Text(
                        AppText.deleteText,
                        style: AppTextStyles.regular.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
            child: count > 0
                ? Text(
                    "($count)",
                    style: AppTextStyles.bold.copyWith(
                      fontSize: Dimensions.fontSizeLarge,
                      color: Colors.white,
                    ),
                  )
                : SizedBox.shrink(),
          ).paddingSymmetric(vertical: 12, horizontal: 24),
        ),
      );
    });
  }
}
