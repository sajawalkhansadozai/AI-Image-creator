import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/utils/dimensions.dart';

Widget customAppBar({
  required BuildContext context,
  required VoidCallback onSettingTap,
  required VoidCallback onProButtonTap,
  required String containerText,
}) {
  final width = MediaQuery.of(context).size.width;
  final height = MediaQuery.of(context).size.height;

  return AppBar(
    elevation: 40,
    automaticallyImplyLeading: false,
    backgroundColor: Colors.white,
    surfaceTintColor: Colors.transparent,
    title: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(
          AppImages.appLogo,
          height: height * 0.08,
          width: width * 0.08,
        ),
        SizedBox(width: width * 0.02),
        Text(
          AppText.imaginMeText,
          style: AppTextStyles.medium.copyWith(
            color: AppColors.blackColor,
            // fontSize: 32,
            fontSize: width * 0.08,
          ),
        ),
        Spacer(),
        Padding(
          padding: EdgeInsetsGeometry.symmetric(vertical: 8, horizontal: 12),
          child: GestureDetector(
            onTap: onProButtonTap,
            child: Container(
              height: height * 0.04,
              // width: width * 0.18,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(
                  Dimensions.RADIUS_DEFAULT + 2,
                ),
                color: AppColors.lightPurpleColor.withValues(alpha: 0.35),
                border: Border.all(
                  width: 0.5,
                  color: AppColors.lightPurpleColor,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(width: width * 0.03),
                  Image.asset(
                    AppImages.proIcon,
                    height: height * 0.05,
                    width: width * 0.05,
                  ),
                  SizedBox(width: width * 0.01),
                  Text(
                    containerText,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.regular.copyWith(
                      fontWeight: FontWeight.w800,
                      fontStyle: FontStyle.italic,
                      color: AppColors.purpleButtonGradientColor,
                      fontSize: width * 0.04,
                    ),
                  ),
                  SizedBox(width: width * 0.03),
                ],
              ),
            ),
          ),
        ),
        GestureDetector(
          onTap: onSettingTap,
          child: Image.asset(
            AppImages.settingIcon,
            height: height * 0.08,
            width: width * 0.08,
          ),
        ),
      ],
    ),
  );
}
