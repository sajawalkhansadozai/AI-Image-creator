import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_text_style.dart';

Widget enableFreeTrailWidget({
  required String text,
  required double height,
  required double width,
  required var switchButton,
  required bool isSwitchMode,
}) {
  return Container(
    height: height * 0.058,
    width: width * 0.9,
    decoration: BoxDecoration(
      border: Border.all(width: 0.5, color: AppColors.greyColor),
      borderRadius: BorderRadius.circular(20),
      color: AppColors.whiteColor,
    ),
    child: Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: AppTextStyles.medium.copyWith(
              fontSize: width * 0.05,
              color: AppColors.blackColor,
            ),
          ),
          Transform.scale(
            scaleX: 0.7,
            scaleY: 0.7,
            //switch
            child: Switch(
              value: isSwitchMode,
              onChanged: switchButton,
              activeTrackColor: AppColors.accentGreenColor,
              inactiveTrackColor: AppColors.lightGrayColor,
              inactiveThumbColor: AppColors.whiteColor,
            ),
          ),
        ],
      ),
    ),
  );
}
