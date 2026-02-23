import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controller/iap_controller.dart';
import 'package:imagine_me/ui/Widgets/Gallery%20Widgets/custom_app_button.dart';
import 'package:imagine_me/ui/Widgets/IAP%20widgets/enable_trail_wiget.dart';
import 'package:imagine_me/ui/Widgets/IAP%20widgets/ending_row_widget.dart';
import 'package:imagine_me/ui/Widgets/IAP%20widgets/featues_widget.dart';
import 'package:imagine_me/ui/screens/Rate_Screen/rate_us_screen.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_routes.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';

import 'iap_plan_selection.dart';
import 'iap_text_modes.dart';

class IapScreen extends StatefulWidget {
  const IapScreen({super.key});

  @override
  State<IapScreen> createState() => _IapScreenState();
}

class _IapScreenState extends State<IapScreen> {
  final controller = Get.put(IapController());
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        image: DecorationImage(
          image: AssetImage(AppImages.iapBgImage),
          fit: BoxFit.fill,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //close button
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        //***back navigation here***//
                      },
                      child: Image.asset(
                        AppImages.iapCloseIcon,
                        width: width * 0.08,
                      ),
                    ),
                  ],
                ).paddingOnly(right: width * 0.05),
                SizedBox(height: height * 0.045),
                //mian content
                Container(
                  height: height * .67,
                  width: width * 0.9,
                  decoration: BoxDecoration(
                    border: Border.all(width: 0.5, color: AppColors.greyColor),
                    borderRadius: BorderRadius.circular(40),
                    color: AppColors.whiteColor,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        //title
                        Padding(
                          padding: EdgeInsets.only(top: height * .020),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                AppText.imagineProText,
                                style: AppTextStyles.semibold.copyWith(
                                  fontSize: width * .06,
                                  color: AppColors.blackColor,
                                ),
                              ),
                              SizedBox(width: width * 0.01),
                              Image.asset(
                                AppImages.iapProIcon,
                                height: height * 0.04,
                                width: width * 0.09,
                              ),
                            ],
                          ),
                        ),
                        //subtitle
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.008,
                          ),
                          child: Text(
                            AppText.iapSubtitleText,
                            maxLines: 2,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.regular.copyWith(
                              fontSize: width * 0.04,
                              color: AppColors.blackColor,
                            ),
                          ),
                        ),

                        //what you get + features
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(
                                left: width * .05,
                                top: height * 0.02,
                              ),
                              child: Text(
                                AppText.whatYouGetText,
                                style: AppTextStyles.bold.copyWith(
                                  fontSize: width * 0.05,
                                ),
                              ),
                            ),
                            IapFeatures(),
                          ],
                        ),
                        SizedBox(height: height * 0.01),
                        Image.asset(
                          AppImages.divider,
                          width: width * 0.9,
                          height: height * 0.01,
                        ),
                        SizedBox(height: height * 0.02),
                        //free trail enable
                        Obx(
                          () => enableFreeTrailWidget(
                            isSwitchMode: controller.isSwitchMode.value,
                            text: AppText.enableFreeTrialText,
                            height: height,
                            width: width,
                            switchButton: (value) =>
                                controller.toggleSwitchMode(),
                          ),
                        ),
                        SizedBox(height: height * 0.01),
                        //plan selection
                        IapPlanSelection(),
                        //text modes
                        Expanded(child: IapTextModes()),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: height * 0.01),
                //continue btn
                Obx(
                  () => customAppButton(
                    text:
                        controller.isSwitchMode.value &&
                            controller.isSelected.value == 0
                        ? AppText.startFreeTrialText
                        : AppText.continueText,
                    height: height * 0.060,
                    width: width * 0.9,
                    onTap: () {
                      //*****next navigation here****//
                      Get.toNamed(AppRoutes.rateusscreen);
                    },
                    context: context,
                  ),
                ),
                //bottom privacy row
                SizedBox(height: height * 0.01),
                IapEndingRow(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
