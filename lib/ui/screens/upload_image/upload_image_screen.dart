import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/explore/explore_controller.dart';
import 'package:imagine_me/controllers/explore/generationcardcontroller.dart';
import 'package:imagine_me/ui/screens/HomeScreen/styles_bottom_sheet.dart';
import 'package:imagine_me/ui/screens/upload_image/uploadimage_withoutstyles.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/widgets/upload_image/analyzer_card.dart';
import 'package:imagine_me/widgets/upload_image/imagetextfield.dart';
import 'package:imagine_me/widgets/explore_design_widgets/explore_screen_appbar.dart';
// import 'package:imagine_me/widgets/upload_image/message_input_card.dart';

class UpLoadImageScreen extends GetView<ExploreController> {
const UpLoadImageScreen({super.key});

@override
Widget build(BuildContext context) {
final GenerationCardController generationController =
Get.put(GenerationCardController());


List<String> imagePaths = [
  AppImages.style1,
  AppImages.style2,
  AppImages.style3,
  AppImages.style4,
  AppImages.style5,
];

double screenWidth = MediaQuery.of(context).size.width;
double topHeight = 270;

return Scaffold(
  backgroundColor: Colors.white,
  resizeToAvoidBottomInset: true,
  appBar: ExploreScreenAppbar(
    onBackTap: () => Get.back(),
    rightText: AppText.three,
  ),
  body: Stack(
    children: [
      // -------------------- TOP IMAGES (NO BLUR) --------------------
      Positioned(
        top: 0,
        left: 0,
        right: 0,
        height: topHeight + 70,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
                top: 65,
                left: 48,
                child: Image.asset(AppImages.boderimage3, width: 165)),
            Positioned(
                top: 25,
                left: 180,
                child: Image.asset(AppImages.biderimage1, width: 150)),
            Positioned(
                top: 95,
                left: 115,
                child: Image.asset(AppImages.boderimage2, width: 170)),
            Positioned(
              bottom: 1,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {                   
                    },
                    child: Text(
                      AppText.uploadtext,
                      style: AppTextStyles.regular.copyWith(
                          fontSize: 14, color: Color(0xFF888888)),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    AppText.uploadtext2,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.regular.copyWith(
                        fontSize: 14, color: Color(0xFF888888)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // -------------------- SCROLL CONTENT --------------------
      SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: Column(
          children: [
            SizedBox(height: 50),
            SizedBox(height: topHeight - 10),

            // -------------------- FULL BLUR GLASS CONTAINER --------------------
            Positioned(
  left: 0,
  right: 0,
  bottom: 0,
  child: Stack(
    children: [
      //  MAIN BOTTOM PANEL
     ClipRRect(
  borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
  child: Container(
    // width: double.infinity,
    decoration: BoxDecoration(
      image: const DecorationImage(
        image: AssetImage(AppImages.bgimage), // <-- your uploaded image
        fit: BoxFit.cover,
      ),
     
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          // ------------ Styles Header ------------
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  Get.to(const UploadImageWithOutStyles());
                },
                child: Text(
                  AppText.styles,
                  style: AppTextStyles.medium.copyWith(
                    color: const Color(0xFF2C2C2C),
                    fontSize: 18,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                   showModalBottomSheet(
                  useSafeArea: true,
                  isScrollControlled: true,
                  context: context,
                  builder: (context) => SeeAllStylesBottomSheet(),
                );
                },
                child: Text(
                  AppText.seeall,
                  style: AppTextStyles.medium.copyWith(
                    fontSize: 14,
                    color: const Color(0xFF888888),
                  ),
                ),
              ),
            ],
          ),
    
          const SizedBox(height: 12),
    
          // ------------ Horizontal Styles ------------
          SizedBox(
            height: screenWidth * 0.24,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: imagePaths.length,
              padding: const EdgeInsets.only(right: 10),
              itemBuilder: (context, index) {
                return Obx(() {
                  bool isSelected =
                      generationController.selectedIndex.value == index;
    
                  return GestureDetector(
                    onTap: () {
                      generationController.selectedIndex.value = index;
                      generationController.buttonTapped.value =
                          !generationController.buttonTapped.value;
                      _showAnalyzerDialog(context);
                    },
                    child: Container(
                      width: screenWidth * 0.24,
                      height: screenWidth * 0.24,
                      margin: const EdgeInsets.only(right: 6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: isSelected
                            ? const LinearGradient(
                                colors: [
                                  Color(0xFF8A45FF),
                                  Color(0xFFFF7EB3),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              )
                            : null,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(2.6),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                              image: AssetImage(imagePaths[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                });
              },
            ),
          ),
    
          const SizedBox(height: 10),
    
          // ------------ Style Names ------------
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _styleText(AppText.aiavatar),
              _styleText(AppText.classical),
              _styleText(AppText.cyberpunk),
              _styleText(AppText.anime),
            ],
          ),
    
          const SizedBox(height: 20),
    
          // ------------ Message Input ------------
          MessageInputCard(),
        ],
      ),
    ),
  ),
),

    ],
  ),
),

          ],
        ),
      ),
    ],
  ),
);


}

Widget _styleText(String text) {
return Text(
text,
style: AppTextStyles.medium
.copyWith(fontSize: 12, color: Color(0xFF2C2C2C)),
);
}

void _showAnalyzerDialog(BuildContext context) {
Get.dialog(
Center(
child: Material(
color: Colors.transparent,
child: SizedBox(
width: 360,
height: 280,
child: AnalyzerCard(
title: AppText.analyzingtext,
subtitle: AppText.checkingimage,
onTap: () {
Get.back();
},
analyzer: null,
),
),
),
),
barrierDismissible: true,
barrierColor: Colors.black.withOpacity(0.5),
);
}
}
