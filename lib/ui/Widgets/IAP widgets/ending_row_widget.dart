import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';

class IapEndingRow extends StatelessWidget {
  const IapEndingRow({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          AppText.termsAndConditionsText,
          style: AppTextStyles.medium.copyWith(
            decoration: TextDecoration.underline,
            decorationStyle: TextDecorationStyle.solid,
            fontSize: width * 0.033,
            color: AppColors.darkGreyColor,
          ),
        ),
        Container(
          width: width * 0.05,
          height: height * 0.007,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.darkGreyColor,
          ),
        ),
        Text(
          AppText.privacyPolicyText,
          style: AppTextStyles.medium.copyWith(
            decoration: TextDecoration.underline,
            decorationStyle: TextDecorationStyle.solid,
            fontSize: width * 0.033,
            color: AppColors.darkGreyColor,
          ),
        ),
        Container(
          width: width * 0.04,
          height: height * 0.007,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.darkGreyColor,
          ),
        ),
        Text(
          AppText.restoreText,
          style: AppTextStyles.medium.copyWith(
            decoration: TextDecoration.underline,
            decorationStyle: TextDecorationStyle.solid,
            fontSize: width * 0.033,
            color: AppColors.darkGreyColor,
          ),
        ),
      ],
    );
  }
}
