import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';

class PlanSelectionContainer extends StatelessWidget {
  final String price;
  final String weeklyOrAnnualText;
  final bool isSelected;
  final VoidCallback onTap;
  const PlanSelectionContainer({
    super.key,
    required this.price,
    required this.weeklyOrAnnualText,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(
        vertical: height * 0.024,
        horizontal: width * 0.005,
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(isSelected ? 2 : 0.5),
          decoration: BoxDecoration(
            color: !isSelected ? AppColors.greyColor : null,
            gradient: isSelected
                ? LinearGradient(
                    colors: [
                      AppColors.purpleGradientColor,
                      AppColors.pinkGradientColor,
                    ],
                  )
                : null,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            height: height * .13,
            width: width * 0.4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(19),
              color: AppColors.whiteColor,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      price,
                      style: AppTextStyles.semibold.copyWith(
                        fontSize: width * 0.05,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),
                  Flexible(
                    child: Text(
                      AppText.perWeekText,
                      style: AppTextStyles.light.copyWith(
                        fontSize: width * 0.033,
                        color: AppColors.darkGreyColor,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  Flexible(
                    child: Image.asset(
                      AppImages.divider,
                      height: height * 0.01,
                      width: width,
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  Flexible(
                    child: Text(
                      weeklyOrAnnualText,
                      style: AppTextStyles.medium.copyWith(
                        fontSize: width * 0.04,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget offerContainer({
  required BuildContext context,
  required double contianerWidth,
  required bool isSelected,
  required String discountText,
}) {
  final width = MediaQuery.of(context).size.width;
  final height = MediaQuery.of(context).size.height;
  return Container(
    height: height * 0.032,
    width: contianerWidth,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color: isSelected ? AppColors.purpleColor : AppColors.whiteColor,
      border: Border.all(width: 0.5, color: AppColors.greyColor),
    ),
    child: Center(
      child: Text(
        discountText,
        textAlign: TextAlign.center,
        style: AppTextStyles.semibold.copyWith(
          fontSize: width * 0.033,
          color: isSelected ? AppColors.whiteColor : AppColors.purpleColor,
        ),
      ),
    ),
  );
}
