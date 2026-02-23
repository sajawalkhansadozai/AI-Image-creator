import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/exit_no_connection/imaginemecontroller.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';


class ExploreRecreationCard extends GetView<ImagineeMeController> {
  ExploreRecreationCard({super.key});

  // Make it reactive because editText requires RxString
  final RxString promptText = AppText.promptText2.obs;
    final ImagineeMeController controller = Get.put(ImagineeMeController());

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFDCDCDC), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Obx(() => Text(
                promptText.value,
                style: AppTextStyles.regular.copyWith(
                  fontSize: 12,
                ),
                // style: const TextStyle(fontSize: 12, color: Colors.black),
              )),

          const SizedBox(height: 12),

          Row(
            children: [
              // EDIT BUTTON
              GestureDetector(
                onTap: () => controller.editText(context, promptText),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDCDCDC),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Image.asset(
                      AppImages.add,
                      width: 15,
                      height: 15,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 16),

              // COPY BUTTON
              GestureDetector(
                onTap: () => controller.copyText(promptText.value),
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDCDCDC),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Image.asset(
                      AppImages.bulb,
                      width: 15,
                      height: 15,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // RECREATE BUTTON
              Obx(
                () => GestureDetector(
                  onTap: () => controller.recreatePortrait(),
                  child: Container(
                    height: 34,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF7D2DFE),
                      borderRadius: BorderRadius.circular(27),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (controller.isLoading.value)
                          const SizedBox(
                            width: 15,
                            height: 15,
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white),
                              strokeWidth: 2,
                            ),
                          )
                        else
                          Image.asset(
                            AppImages.sparkleWhite,
                            height: 24,
                          ),

                        const SizedBox(width: 4),
                         Text(
                        AppText.create,
                        style: AppTextStyles.light.copyWith(
                           fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.w600
                        ),
                          
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
