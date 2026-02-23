import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:imagine_me/ui/widgets/upload_image/add_media_bottom_sheet.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/utils/dimensions.dart';

Widget customTextFieldContainer({
  required BuildContext context,
  required double height,
  required double width,
}) {
  return Container(
    height: height * .150,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(Dimensions.RADIUS_LARGE + 5),
      border: Border.all(width: 1, color: AppColors.lightGrayColor),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: TextField(
            maxLines: 5,
            controller: TextEditingController(),
            style: AppTextStyles.regular.copyWith(
              fontSize: width * .04,
              color: AppColors.blackColor,
            ),
            decoration: InputDecoration(
              border: InputBorder.none,
              hint: Text(
                AppText.whatsYourNextLookText,
                style: AppTextStyles.regular.copyWith(
                  fontSize: width * .04,
                  color: AppColors.darkGeryTextColor,
                ),
              ),
            ),
          ),
        ),
        Row(
          children: [
            //add Button
            GestureDetector(
              onTap: () {
                ImagePickerBottomSheet.show(context);
              },
              child: Image.asset(
                AppImages.addIcon,
                height: height * 0.08,
                width: width * 0.08,
              ),
            ),
            SizedBox(width: width * 0.02),
            //idea Button
            GestureDetector(
              onTap: () {},
              child: Image.asset(
                AppImages.ideaIcon,
                height: height * 0.08,
                width: width * 0.08,
              ),
            ),
            Spacer(),
            //create button
            GestureDetector(
              onTap: () {},
              child: Container(
                width: width * 0.2,
                height: height * 0.04,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(27),
                  color: AppColors.purpleButtonGradientColor.withValues(
                    alpha: 70,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      AppImages.proIcon,
                      height: height * 0.04,
                      width: width * 0.04,
                      color: Colors.white,
                    ),
                    SizedBox(width: width * 0.01),
                    Text(
                      AppText.createText,
                      style: AppTextStyles.semiBold.copyWith(
                        fontSize: width * 0.035,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    ).paddingSymmetric(horizontal: 10),
  );
}
