import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:imagine_me/controller/gallery_controller.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/utils/dimensions.dart';

import 'gallery_list.dart';


Widget selectionWidget({
  required String text,
  required Color textColor,
  required VoidCallback onTap,
  required double width,
  required double height,
}) {
  return Padding(
    padding: EdgeInsets.only(bottom: 6),
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: AppColors.lightGrayColor.withValues(alpha: 0.03),
          border: Border.all(width: 0.5, color: AppColors.lightGrayColor),
        ),
        child: Center(
          child: Text(
            text,
            style: AppTextStyles.regular.copyWith(
              fontSize: Dimensions.fontSizeDefault,
              color: textColor,
            ),
          ),
        ),
      ),
    ),
  );
}

class GallerySubTitleBar extends StatelessWidget {
  final GalleryController controller;
  final double height;
  final double width;

  const GallerySubTitleBar({
    super.key,
    required this.controller,
    required this.height,
    required this.width,
  });
  @override
  Widget build(context) {
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(
        horizontal: width * 0.05,
        vertical: height * 0.02,
      ),
      child: Container(
        width: width,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(width: 0.5, color: AppColors.darkGreyColor),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //select all
            Obx(() {
              if (controller.isSelectionMode.value) {
                return selectionWidget(
                  text: AppText.selectAllText,
                  textColor: AppColors.accentBlueColor,
                  onTap: () {
                    if (controller.selectedItems.length == galleryList.length) {
                      controller
                          .unselectAll(); // already selected → unselect all
                    } else {
                      controller.selectAll(); // select all
                    }
                  },
                  width: width * 0.25,
                  height: height * 0.04,
                );
              }
              //your gallery
              return Text(
                AppText.yourGalleryText,
                textAlign: TextAlign.start,
                style: AppTextStyles.regular.copyWith(
                  fontSize: 20,
                  color: AppColors.darkGeryTextColor,
                ),
              );
            }),

            //select / cancel
            Obx(
              () => selectionWidget(
                text: !controller.isSelectionMode.value
                    ? AppText.selectText
                    : AppText.cancelText,
                textColor: !controller.isSelectionMode.value
                    ? AppColors.accentBlueColor
                    : AppColors.deepRedColor,
                onTap: controller.toggleSelectionMode,
                width: width * 0.2,
                height: height * 0.04,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
