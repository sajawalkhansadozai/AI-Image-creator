import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';

class IapFeatures extends StatefulWidget {
  const IapFeatures({super.key});

  @override
  State<IapFeatures> createState() => _IapFeaturesState();
}

class _IapFeaturesState extends State<IapFeatures> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        //left side features
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              featuesListTile(
                title: AppText.removeAllAdsText,
                height: height,
                width: width,
              ),
              featuesListTile(
                title: AppText.noWatermarksText,
                height: height,
                width: width,
              ),
              featuesListTile(
                title: AppText.fasterProcessingtext,
                height: height,
                width: width,
              ),
            ],
          ),
        ),
        SizedBox(width: width * 0.01),
        //right side features
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              featuesListTile(
                title: AppText.unlockAllStylesText,
                height: height,
                width: width,
              ),
              featuesListTile(
                title: AppText.getMoreCreditsText,
                height: height,
                width: width,
              ),
            ],
          ),
        ),
      ],
    ).paddingOnly(left: width * 0.03);
  }
}

Widget featuesListTile({
  required String title,
  required double height,
  required double width,
}) {
  return ListTile(
    dense: true,
    contentPadding: EdgeInsets.zero,
    minTileHeight: 0,
    horizontalTitleGap: width * 0.01,
    leading: Image.asset(
      AppImages.verifyIcon,
      height: height * 0.03,
      width: width * 0.05,
    ),
    title: Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: AppTextStyles.medium.copyWith(
        fontSize: width * 0.038,
        color: AppColors.blackColor,
      ),
    ),
  );
}
