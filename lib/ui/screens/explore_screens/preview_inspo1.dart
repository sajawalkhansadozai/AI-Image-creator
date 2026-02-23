import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/explore/explore_controller.dart';
import 'package:imagine_me/controllers/explore/generationcardcontroller.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/widgets/explore_design_widgets/explorationcard.dart';
import 'package:imagine_me/widgets/explore_design_widgets/explore_screen_appbar.dart';
import 'package:imagine_me/widgets/explore_design_widgets/generation_card.dart';

class PreviewInspo1 extends GetView<ExploreController> {
  const PreviewInspo1({super.key});

  @override
  Widget build(BuildContext context) {
    final GenerationCardController generationController =
        Get.put(GenerationCardController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ExploreScreenAppbar(
        onBackTap: () {},
        rightText: 'PRO',
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),

            // Title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GestureDetector(
                onTap: () {
                  // Get.to(TryOutScreen());
                },
                child: Text(
                  AppText.exploreinspirations,
                  style: AppTextStyles.regular.copyWith(
                    color: const Color(0xFF656565),
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            // Divider
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Divider(),
            ),

            const SizedBox(height: 12),

            // Grid
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF9D7FEB),
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: controller.refreshItems,
                  child: GridView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 20, // SAME as previous screen
                      mainAxisSpacing: 10,  // SAME as previous screen
                      childAspectRatio: 0.80,
                    ),
                    itemCount: controller.previewinspocard.length,
                    itemBuilder: (context, index) {
                      final item = controller.previewinspocard[index];

                      return ExplorationCard(
                        item: item,
                        onTap: () {
                          controller.selectItem(item);

                          showDialog(
                            context: context,
                            builder: (context) {
                              return GenerationCard(
                                controller: generationController,
                                text: 'After',
                                imageurl: AppImages.afternew,
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
