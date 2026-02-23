import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';

class GalleryPreview extends StatelessWidget {
  final VoidCallback onClosebtn;
  final VoidCallback onCopyTap;
  final String style;
  final String imagePath;

  const GalleryPreview({
    super.key,
    required this.onClosebtn,
    required this.onCopyTap,
    required this.style,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Container(
      height: height * 0.65,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(width: 0.5, color: AppColors.greyColor),
        color: AppColors.whitishColor,
      ),
      child: Padding(
        padding: EdgeInsets.all(height * 0.01),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: height * 0.44,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(imagePath),
                    fit: BoxFit.fill,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Align(
                    alignment: AlignmentGeometry.topRight,
                    child: GestureDetector(
                      onTap: onClosebtn,
                      child: Image.asset(
                        AppImages.closeIcon,
                        height: height * 0.08,
                        width: width * 0.08,
                      ),
                    ),
                  ),
                ),
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //prompt and copy button row
                      SizedBox(height: height * 0.01),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            AppText.promptPreviewText,
                            style: AppTextStyles.medium.copyWith(
                              fontSize:
                                  width * 0.05, //Dimensions.fontSizeExtraLarge,
                              color: AppColors.blackColor,
                              decoration: TextDecoration.none,
                            ),
                          ),
                          GestureDetector(
                            onTap: onCopyTap,
                            child: Image.asset(
                              AppImages.copyIcon,
                              height: height * 0.035,
                              width: width * 0.08,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.01),
                      //prompt detail
                      Expanded(
                        child: Text(
                          AppText.promptDetailText,
                          softWrap: true,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.regular.copyWith(
                            fontSize: width * 0.04, //Dimensions.fontSizeLarge,
                            color: AppColors.blackColor,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                      //style
                      SizedBox(height: height * 0.01),
                      Text(
                        style,
                        softWrap: true,
                        selectionColor: Colors.transparent,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,
                        style: AppTextStyles.medium.copyWith(
                          fontSize: width * 0.04, //Dimensions.fontSizeLarge,
                          color: AppColors.darkGreyColor,
                          decoration: TextDecoration.none,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
