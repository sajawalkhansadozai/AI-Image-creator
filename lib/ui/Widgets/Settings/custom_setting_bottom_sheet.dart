import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:imagine_me/ui/widgets/Settings/setting_card_tile.dart';
import 'package:imagine_me/ui/widgets/Settings/setting_custom_container.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/utils/dimensions.dart';

class SettingBottomSheetWiget extends StatefulWidget {
  const SettingBottomSheetWiget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _SettingBottomSheetWigetState();
  }
}

class _SettingBottomSheetWigetState extends State<SettingBottomSheetWiget> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Container(
        height: height * 0.8,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: AppColors.whitishColor,
          border: Border.all(width: 1, color: AppColors.greyColor),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //title bar
            Stack(
              alignment: Alignment.center,
              children: [
                Text(
                  AppText.settingsText,
                  style: AppTextStyles.semiBold.copyWith(
                    fontSize: width * 0.06, // Dimensions.fontSizeOverLarge,
                    color: AppColors.blackColor,
                  ),
                ),
                Align(
                  alignment: AlignmentGeometry.topRight,
                  child: GestureDetector(
                    onTap: () => Get.back(),
                    child: Image.asset(
                      AppImages.closeIcon,
                      height: height * 0.07,
                      width: width * 0.07,
                    ),
                  ),
                ),
              ],
            ),

            //container
            settingCustomContainer(
              height: height,
              width: width,
              imagePath: AppImages.proIcon,
              title: AppText.settingTitleText,
              subtitle: AppText.settingSubtitleText,
            ),
            SizedBox(height: height * 0.02),
            Text(
              AppText.helpAndContactText,
              style: AppTextStyles.medium.copyWith(
                fontSize: Dimensions.fontSizeExtraLarge,
                color: AppColors.blackColor,
              ),
            ).paddingOnly(left: 8),
            //1st card
            Card.filled(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(25),
                side: BorderSide(width: 0.5, color: AppColors.greyColor),
              ),
              child: Padding(
                padding: EdgeInsets.all(height * 0.01),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    settingCardTile(
                      width: width,
                      height: height,
                      onTap: () {},
                      iconPath: AppImages.shareIcon,
                      title: AppText.shareAppText,
                    ),
                    settingCardTile(
                      width: width,
                      height: height,
                      onTap: () {},
                      iconPath: AppImages.sendIcon,
                      title: AppText.sendFeedbackText,
                    ),
                    settingCardTile(
                      width: width,
                      height: height,
                      onTap: () {},
                      iconPath: AppImages.rateUsIcon,
                      title: AppText.rateUsText,
                    ),
                    settingCardTile(
                      width: width,
                      height: height,
                      onTap: () {},
                      iconPath: AppImages.headsetIcon,
                      title: AppText.customerSupportText,
                    ),
                  ],
                ),
              ),
            ).paddingSymmetric(vertical: height * 0.008),
            //2nd card
            Card.filled(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(25),
                side: BorderSide(width: 0.5, color: AppColors.greyColor),
              ),
              child: Padding(
                padding: EdgeInsets.all(height * 0.01),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    settingCardTile(
                      width: width,
                      onTap: () {},
                      height: height,
                      iconPath: AppImages.termsIcon,
                      title: AppText.termAndConditionsText,
                    ),
                    settingCardTile(
                      width: width,
                      height: height,
                      onTap: () {},
                      iconPath: AppImages.privacytIcon,
                      title: AppText.privacyPolicyText,
                    ),
                  ],
                ),
              ),
            ).paddingSymmetric(vertical: height * 0.008),
            //3rd card
            Card.filled(
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(25),
                side: BorderSide(width: 0.5, color: AppColors.greyColor),
              ),
              child: Padding(
                padding: EdgeInsets.all(height * 0.01),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    settingCardTile(
                      width: width,
                      onTap: () {},
                      height: height,
                      iconPath: AppImages.restoreIcon,
                      title: AppText.restorePurchaseText,
                    ),
                    settingCardTile(
                      width: width,
                      onTap: () {},
                      height: height,
                      iconPath: AppImages.versionIcon,
                      title: AppText.appVersionText,
                      version1Text: AppText.version1Text,
                    ),
                  ],
                ),
              ),
            ).paddingSymmetric(vertical: height * 0.008),
          ],
        ).paddingSymmetric(horizontal: width * 0.03),
      ),
    );
  }
}
