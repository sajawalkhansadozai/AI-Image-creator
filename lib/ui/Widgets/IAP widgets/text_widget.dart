import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_text_style.dart';

Widget textWidget({
  required BuildContext context,
  required String icon,
  required String text,
}) {
  final width = MediaQuery.of(context).size.width;
  final height = MediaQuery.of(context).size.height;
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Image.asset(icon, height: height * 0.04, width: width * 0.05),
      SizedBox(width: width * 0.01),
      Text(
        text,
        maxLines: 1,
        softWrap: true,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.regular.copyWith(
          fontSize: width * 0.033,
          color: AppColors.darkGreyColor,
        ),
      ),
    ],
  );
}
