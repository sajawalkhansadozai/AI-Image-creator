import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/utils/dimensions.dart';

Widget customAppButton({
  required String text,
  required double height,
  required double width,
  Widget? child,
  required VoidCallback onTap,
  required BuildContext context,
}) {
  return Padding(
    padding: EdgeInsetsGeometry.symmetric(horizontal: 24, vertical: 12),
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimensions.RADIUS_LARGE + 1),
          gradient: LinearGradient(
            end: AlignmentGeometry.bottomCenter,
            begin: AlignmentGeometry.topCenter,
            colors: [AppColors.blueButtonGradientColor, AppColors.purpleButtonGradientColor],
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (child != null) child, // only added when provided
            if (child != null) SizedBox(width: width * 0.01),
            Text(
              text,
              style: AppTextStyles.bold.copyWith(
                fontSize: width * 0.04,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
