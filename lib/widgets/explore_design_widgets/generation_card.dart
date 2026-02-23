import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/explore/explore_controller.dart';
import 'package:imagine_me/controllers/explore/generationcardcontroller.dart';
import 'package:imagine_me/ui/screens/explore_screens/try_out_screen.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/widgets/explore_design_widgets/dot_indicator.dart';

class GenerationCard extends StatelessWidget {
  final GenerationCardController controller;
  final String? text;
  final String imageurl;

  const GenerationCard({
    super.key,
    required this.controller,
    required this.text,
    required this.imageurl,
  });

  @override
  Widget build(BuildContext context) {
    final exploreController = Get.find<ExploreController>();

    // Responsive screen width
    double screenWidth = MediaQuery.of(context).size.width;

    // Maintain proportional image height
    double imageHeight = screenWidth * 0.90;

    return Obx(() {
      final generation = controller.generation.value;

      if (generation == null) return const SizedBox.shrink();

      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ---------------- IMAGE WITH DOT INDICATOR ----------------
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          imageurl,
                          width: double.infinity,
                          height: imageHeight,
                          fit: BoxFit.cover,
                        ),
                      ),

                      // Gradient Overlay
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Container(
                          width: double.infinity,
                          height: imageHeight,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              end: Alignment.bottomLeft,                           
                              colors: [
                                const Color(0xFF1C1C1C).withOpacity(0.07),
                                Color(0xFF1C1C1C).withOpacity(0.9) 
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Dot Indicator → Responsive Positioned
                      Positioned(
  bottom: 10, // fixed distance from bottom of image
  left: 0,
  right: 0,
  child: Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      // Label text
      Text(
        text ?? '',
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      const SizedBox(height: 0),
      // Dot indicator
      TwoDotIndicator(controller: exploreController),
    ],
  ),
),
                      // CLOSE ICON
                      Positioned(
                        right: 16,
                        top: 16,
                        child: GestureDetector(
                          onTap: controller.dismissCard,
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: const BoxDecoration(
                              color: Color(0xFFF2F2F2),
                              shape: BoxShape.circle,
                            ),
                            child: Image(
                              image: AssetImage(AppImages.boldcross),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // ---------------- PROMPT SECTION ----------------
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppText.prompt,
                        style: AppTextStyles.medium.copyWith(
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        generation.prompt,
                        maxLines: controller.isExpanded.value ? null : 3,
                        overflow: controller.isExpanded.value
                            ? TextOverflow.visible
                            : TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                      ),

                      if (generation.prompt.length > 100)
                        GestureDetector(
                          onTap: controller.toggleExpanded,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              AppText.avatar,
                              style: AppTextStyles.medium.copyWith(
                                fontSize: 16,
                                color: Color(0xFF888888),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ---------------- TRY OUT BUTTON ----------------
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF4A00C8),
                          Color(0xFF7D2DFE),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        controller.onTryOut();
                        Get.to(TryOutScreen());
                        showDialog(
                          context: context,
                          builder: (_) {
                            return GenerationCard(
                              controller: controller,
                              text: AppText.before,
                              imageurl: AppImages.before,
                            );
                          },
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        AppText.tryout,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      );
    });
  }
}
