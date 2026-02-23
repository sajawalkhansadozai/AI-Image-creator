import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_text_style.dart';

Widget galleryListTile({
  required String detail,
  required String style,
  required String imagePath,
  required var onMenuTap,
  required BuildContext context,
}) {
  final width = MediaQuery.of(context).size.width;
  final height = MediaQuery.of(context).size.height;
  return Row(
    children: [
      Container(
        height: height * 0.080,
        width: width * 0.2,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.fill,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      SizedBox(width: width * 0.03),
      Expanded(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //detail
            Text(
              detail,
              softWrap: true,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.regular.copyWith(
                fontSize: width * 0.04, // Dimensions.fontSizeLarge,
                color: AppColors.blackColor,
              ),
            ),
            SizedBox(height: height * 0.015),
            //style
            Text(
              style,
              softWrap: true,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.regular.copyWith(
                fontSize: width * 0.035, //Dimensions.fontSizeDefault,
                color: AppColors.darkGeryTextColor,
              ),
            ),
          ],
        ),
      ),
      SizedBox(width: width * 0.05),
      GestureDetector(
        onTapDown: (details) {
          final tapPosition = details.globalPosition;
          onMenuTap(tapPosition); // pass to controller
        },
        child: Icon(
          Icons.more_vert_outlined,
          color: AppColors.blackColor,
          size: 38,
        ),
      ),
    ],
  ).paddingSymmetric(vertical: 10, horizontal: 20);
}
