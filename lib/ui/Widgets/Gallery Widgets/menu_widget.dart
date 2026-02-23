import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';

class MenuWidget extends StatelessWidget {
  final VoidCallback onDeleteTap;
  final VoidCallback onPreviewTap;
  final VoidCallback onDownloadImageTap;
  final VoidCallback onShareTap;
  const MenuWidget({
    super.key,
    required this.onDeleteTap,
    required this.onPreviewTap,
    required this.onDownloadImageTap,
    required this.onShareTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Container(
      height: height * 0.18,
      width: width * 0.5,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //preview
          Expanded(
            child: GestureDetector(
              onTap: onPreviewTap,
              child: Row(
                children: [
                  SizedBox(width: width * 0.05),
                  Image.asset(
                    AppImages.previewIcon,
                    color: AppColors.blackColor,
                    height: height * 0.05,
                    width: width * 0.05,
                  ),
                  SizedBox(width: width * 0.025),
                  Text(
                    AppText.previewText,
                    style: TextStyle(
                      fontFamily: 'Lato',
                      fontSize: width * 0.033,
                      color: AppColors.blackColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),

          //download image
          Expanded(
            child: GestureDetector(
              onTap: onPreviewTap,
              child: Row(
                children: [
                  SizedBox(width: width * 0.05),
                  Image.asset(
                    AppImages.downloadIcon,
                    color: AppColors.blackColor,
                    height: height * 0.05,
                    width: width * 0.05,
                  ),
                  SizedBox(width: width * 0.025),
                  Text(
                    AppText.downloadImageText,
                    style: TextStyle(
                      fontFamily: 'Lato',
                      fontSize: width * 0.033,
                      color: AppColors.blackColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),

          //share
          Expanded(
            child: GestureDetector(
              onTap: onPreviewTap,
              child: Row(
                children: [
                  SizedBox(width: width * 0.05),
                  Image.asset(
                    AppImages.shareIcon,
                    color: AppColors.blackColor,
                    height: height * 0.05,
                    width: width * 0.05,
                  ),
                  SizedBox(width: width * 0.025),
                  Text(
                    AppText.shareText,
                    style: TextStyle(
                      fontFamily: 'Lato',
                      fontSize: width * 0.033,
                      color: AppColors.blackColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),

          //delete
          Expanded(
            child: GestureDetector(
              onTap: onPreviewTap,
              child: Row(
                children: [
                  SizedBox(width: width * 0.05),
                  Image.asset(
                    AppImages.deleteIcon,
                    color: AppColors.deepRedColor,
                    height: height * 0.05,
                    width: width * 0.05,
                  ),
                  SizedBox(width: width * 0.025),
                  Text(
                    AppText.deleteText,
                    style: TextStyle(
                      fontFamily: 'Lato',
                      fontSize: width * 0.033,
                      color: AppColors.deepRedColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
