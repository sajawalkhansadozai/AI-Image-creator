import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text_style.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/dimensions.dart';
import 'analyzing_upload_popup.dart';

class ImagePickerBottomSheet {
  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 32),
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.whitishColor,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppColors.greyColor, width: 1),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(width: 32,),
                  Text(
                    "Media Source",
                    style: AppTextStyles.semiBold.copyWith(
                      color: AppColors.blackColor,
                      fontSize: Dimensions.fontSizeOverLarge,
                    ),
                  ),

                  // Close button on the right
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        color: AppColors.darkGeryTextColor.withOpacity(.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.close,
                        size: 20,
                        color: AppColors.blackColor,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32,),
              Container(
                padding: EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: AppColors.lightGrayColor,   // your color
                      width: 0.5,           // border thickness
                    ),
                  ),
                ),
              child: Row(
                children: [
                  Image.asset(AppImages.cameraIcon,height: 32,width: 32,),
                  SizedBox(width: 12,),
                  Text("Take photo from camera",style: AppTextStyles.regular.copyWith(
                    fontSize: Dimensions.fontSizeLarge,
                    color: AppColors.blackColor
                  ),)
                ],
              ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                  CenterPopup.show(
                    context,
                    text: "Hello! This is a reusable popup.",
                  );
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: AppColors.lightGrayColor,   // your color
                        width: 0.5,           // border thickness
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Image.asset(AppImages.galleryIcon,height: 32,width: 32,),
                      SizedBox(width: 12,),
                      Text("Take photo from gallery",style: AppTextStyles.regular.copyWith(
                          fontSize: Dimensions.fontSizeLarge,
                          color: AppColors.blackColor
                      ),)
                    ],
                  ),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
