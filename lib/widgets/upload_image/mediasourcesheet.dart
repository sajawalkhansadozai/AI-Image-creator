import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';

class MediaSourceSheet extends StatelessWidget {
  final VoidCallback onCameraTap;
  final VoidCallback onGalleryTap;

  const MediaSourceSheet({
    super.key,
    required this.onCameraTap,
    required this.onGalleryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xFFf8f8f8),
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 40),
              const Text(
                AppText.mediasource,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              GestureDetector(
                onTap: () => Get.back(),
                child:  GestureDetector(
                // onTap: () => controller.editText(context, promptText),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDCDCDC),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Image.asset(
                      AppImages.cross,
                      width: 15,
                      height: 15,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              ),
            ],
          ),
      
          const SizedBox(height: 20),
      
           Divider(
          color: Color(0xFFDCDCDC),   // Change color here
          thickness: 0.5,        
        ),
         ListTile(
    leading:Container(
    height: 32,
    width: 32,
    decoration: BoxDecoration(
      color: Color(0xFFFFFFFF),
      shape: BoxShape.circle, 
      
    ),
    child: Image(image: AssetImage(AppImages.camera)),
  ),
    title:  Text(AppText.cameratext,style: AppTextStyles.regular.copyWith(
    fontSize: 16
  ),),
  onTap: onCameraTap,
),
      
         Divider(
  color: Color(0xFFDCDCDC),   // Change color here
  thickness: 0.5,         
),
      
          ListTile(
            leading: Container(
              height: 32,
              width: 32,
              decoration: BoxDecoration(
              color: Color(0xFFFFFFFF),
              shape: BoxShape.circle, 
              ),
              child: Image(image: AssetImage(AppImages.flower)),
            ),
            title:  Text(AppText.gallerytext,style: AppTextStyles.regular.copyWith(
              fontSize: 16
            ),),
            onTap: onGalleryTap,
          ),
        ],
      ),
    );
  }
}
