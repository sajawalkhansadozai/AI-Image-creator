import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text_style.dart';

Widget settingCustomContainer({
  required double height,
  required double width,
  required String imagePath,
  required String title,
  required String subtitle,
}) {
  return Container(
    height: height * 0.110,
    width: width * 0.9,
    decoration: BoxDecoration(
      image: DecorationImage(
        image: AssetImage(AppImages.settingContainerbg),
        fit: BoxFit.fill,
      ),
      borderRadius: BorderRadius.circular(20),
      border: Border(top: BorderSide(width: 0.5, color: AppColors.greyColor)),
    ),

    child: Row(
      children: [
        SizedBox(width: width * 0.02),
        Image.asset(
          imagePath,
          height: height * 0.07,
          width: width * 0.15,
          color: Colors.white,
          fit: BoxFit.contain,
        ),
        SizedBox(width: width * 0.01),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.semiBold.copyWith(
                    color: Colors.white,
                    fontSize: width * 0.06, //Dimensions.fontSizeOverLarge,
                  ),
                ),
                Flexible(
                  child: Text(
                    subtitle,
                    softWrap: true,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.regular.copyWith(
                      color: Colors.white,
                      fontSize: width * 0.044, // Dimensions.fontSizeLarge,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
