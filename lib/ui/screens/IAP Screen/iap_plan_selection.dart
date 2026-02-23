import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:imagine_me/controller/iap_controller.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';

import '../../Widgets/IAP widgets/plan_selection_widget.dart';

class IapPlanSelection extends StatefulWidget {
  const IapPlanSelection({super.key});

  @override
  State<IapPlanSelection> createState() => _IapPlanSelectionState();
}

class _IapPlanSelectionState extends State<IapPlanSelection> {
  final controller = Get.put(IapController());
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //1st plan
          Stack(
            children: [
              PlanSelectionContainer(
                isSelected: controller.isSelected.value == 0,
                onTap: () {
                  controller.selectPlan(0);
                },
                price: AppText.rs1900Text,
                weeklyOrAnnualText: AppText.weeklyText,
              ),
              //3 days offer
              if (controller.isSelected.value == 0 &&
                  controller.isSwitchMode.value)
                Positioned(
                  left: width * 0.09,
                  top: height * 0.01,
                  child: offerContainer(
                    context: context,
                    contianerWidth: width * 0.25,
                    discountText: AppText.threeDaysFreeText,
                    isSelected: controller.isSelected.value == 0,
                  ),
                ),
            ],
          ),
          //2nd plan
          Stack(
            children: [
              PlanSelectionContainer(
                isSelected: controller.isSelected.value == 1,
                onTap: () {
                  controller.selectPlan(1);
                },
                price: AppText.rs190Text,
                weeklyOrAnnualText: AppText.annualText,
              ),

              //save 90% offer
              Positioned(
                left: width * 0.12,
                top: height * 0.01,
                child: controller.isSelected.value == 1
                    ? //with sparkle
                      Container(
                        width: width * 0.2,
                        height: height * 0.032,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: AssetImage(AppImages.saveBgWithSparkle),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            AppText.save90Text,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.semibold.copyWith(
                              fontSize: width * 0.033,
                              color: AppColors.whiteColor,
                            ),
                          ),
                        ),
                      )
                    : //without sparkle
                      offerContainer(
                        context: context,
                        contianerWidth: width * 0.2,
                        discountText: AppText.save90Text,
                        isSelected: controller.isSelected.value == 1,
                      ),
              ),
              // 99000 per year offer
              Positioned(
                top: height * 0.14,
                left: width * 0.045,
                child: offerContainer(
                  context: context,
                  contianerWidth: width * 0.33,
                  discountText: AppText.rs9900PerYearText,
                  isSelected: controller.isSelected.value == 1,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
