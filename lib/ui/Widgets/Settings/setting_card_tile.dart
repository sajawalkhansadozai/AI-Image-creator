import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_text_style.dart';

Widget settingCardTile({
  required VoidCallback onTap,
  required String iconPath,
  required String title,
  required double height,
  required double width,
  String? version1Text,
}) {
  return ListTile(
    minTileHeight: height * 0.048,
    contentPadding: EdgeInsets.only(right: width * 0.01, left: width * 0.015),
    leading: Image.asset(
      iconPath,
      height: height * 0.06,
      width: width * 0.06,
      color: AppColors.darkBlackTextColor,
    ),
    title: Text(
      title,
      softWrap: true,
      overflow: TextOverflow.ellipsis,
      style: AppTextStyles.regular.copyWith(
        fontSize: width * 0.044, //Dimensions.fontSizeLarge,
        color: AppColors.darkBlackTextColor,
      ),
    ),

    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (version1Text != null)
          Text(
            version1Text,
            style: AppTextStyles.regular.copyWith(
              fontSize: width * 0.033, //Dimensions.fontSizeDefault,
              color: AppColors.darkBlackTextColor,
            ),
          ),
        if (version1Text != null) SizedBox(width: height * 0.003),
        IconButton(
          onPressed: onTap,
          icon: Icon(
            Icons.arrow_forward_ios,
            size: width * 0.06,
            color: AppColors.darkBlackTextColor,
          ),
        ),
      ],
    ),
  );
}
