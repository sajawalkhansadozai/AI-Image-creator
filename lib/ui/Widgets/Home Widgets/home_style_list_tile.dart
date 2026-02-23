import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_text_style.dart';

Widget styleListTile({
  required VoidCallback onTap,
  required double height,
  required double width,
  required String styleImagePath,
  required String styleName,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Column(
      children: [
        Container(
          height: height * 0.09,
          width: width * 0.2,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            image: DecorationImage(
              image: AssetImage(styleImagePath),
              fit: BoxFit.fill,
            ),
          ),
        ),
        SizedBox(height: height * 0.01),
        Text(
          styleName,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.medium.copyWith(
            fontSize: width * 0.03,
            color: AppColors.blackColor,
          ),
        ),
      ],
    ),
  );
}
