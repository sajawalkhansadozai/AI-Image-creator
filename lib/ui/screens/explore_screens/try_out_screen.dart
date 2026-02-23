import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/explore/explore_controller.dart';
import 'package:imagine_me/controllers/explore/generationcardcontroller.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/widgets/explore_design_widgets/explore_recreationcard.dart';
import 'package:imagine_me/widgets/explore_design_widgets/explore_screen_appbar.dart';

class TryOutScreen extends GetView<ExploreController> {
  const TryOutScreen({super.key});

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
    double screenHeight = MediaQuery.of(context).size.height;

    // Base design size (from Figma)
    double baseWidth = 390;
    double baseHeight = 270;

    // Scale factor
    // double scale = screenWidth / baseWidth;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ExploreScreenAppbar(
        onBackTap: () {},
        rightText: AppText.three,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // ---------------------- RESPONSIVE STACK ----------------------
              Center(
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: SizedBox(
                    width: baseWidth,
                    height: baseHeight,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // BACK IMAGE
                        Positioned(
                          top: 65,
                          left: 48,
                          child: Image.asset(
                            AppImages.boderimage3,
                            width: 165,
                          ),
                        ),

                        Positioned(
                          top: 25,
                          left: 180,
                          child: Image.asset(
                            AppImages.biderimage1,
                            width: 150,
                          ),
                        ),

                        Positioned(
                          top: 95,
                          left: 120,
                          child: Image.asset(
                            AppImages.boderimage2,
                            width: 170,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // --------------------- UPLOAD TEXT -------------------------
              Column(
                children: [
                  Center(
                    child: Text(
                      AppText.uploadtext,
                      style: AppTextStyles.regular.copyWith(
                        fontSize: 14,
                        color: const Color(0xFF888888),
                      ),
                    ),
                  ),
                  Text(
                    AppText.uploadtext2,
                    style: AppTextStyles.regular.copyWith(
                      fontSize: 12,
                      color: const Color(0xFF888888),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // --------------------- STYLES HEADER -------------------------
              Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppText.styles,
                      style: AppTextStyles.medium.copyWith(
                        color: const Color(0xFF2C2C2C),
                        fontSize: 18,
                      ),
                    ),
                    Text(
                      AppText.seeall,
                      style: AppTextStyles.medium.copyWith(
                        fontSize: 14,
                        color: const Color(0xFF888888),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: screenHeight * 0.01),

              // --------------------- HORIZONTAL IMAGE LIST -------------------------
              SizedBox(
                height: screenWidth * 0.24,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: imagePaths.length,
                  padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
                  itemBuilder: (context, index) {
                    return Obx(() {
                      bool isSelected =
                          generationController.selectedIndex.value == index;

                     return GestureDetector(
  onTap: () {
    generationController.selectedIndex.value = index;
  },
  child: Container(
    width: screenWidth * 0.24,
    height: screenWidth * 0.24,
    margin: EdgeInsets.only(right: screenWidth * 0.02),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      gradient: isSelected
          ? const LinearGradient(
              colors: [Color(0xFF4A00C8), Color(0xFF7D2DFE)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
          : null,
    ),
    child: Padding(
      padding: const EdgeInsets.all(2.6), // border thickness
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(9), // slightly smaller radius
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

              SizedBox(height: screenHeight * 0.009),

              // ------------------- STYLE NAMES -------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _styleText(AppText.aiavatar, screenWidth),
                  SizedBox(width: 2,),
                  _styleText(AppText.classical, screenWidth),
                  // SizedBox(width: 1,),
                  _styleText(AppText.cyberpunk, screenWidth),
                  _styleText(AppText.anime, screenWidth),
                ],
              ),

              SizedBox(height: screenHeight * 0.03),

              // ------------------ RESPONSIVE CARD -------------------
              ExploreRecreationCard(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _styleText(String text, double screenWidth) {
    return Text(
      text,
      style: AppTextStyles.medium.copyWith(
        fontSize: 12,
        color: const Color(0xFF2C2C2C),
      ),
    );
  }
}
