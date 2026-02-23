import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:imagine_me/controllers/api_controllers/style_controller.dart';
import 'package:imagine_me/ui/widgets/Home%20Widgets/home_styles_list.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import '../../widgets/Gallery Widgets/custom_app_button.dart';
import '../../widgets/Home Widgets/home_style_list_tile.dart';

class SeeAllStylesBottomSheet extends StatelessWidget {
   SeeAllStylesBottomSheet({super.key});
  final StyleController styleController = Get.put(StyleController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Container(
        height: height * 0.9,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          color: AppColors.whitishColor,
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //title bar
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Text(
                          AppText.chooseStylesText,
                          style: AppTextStyles.semiBold.copyWith(
                            fontSize: width * 0.05,
                            color: AppColors.blackColor,
                          ),
                        ),
                        Align(
                          alignment: AlignmentGeometry.topRight,
                          child: GestureDetector(
                            onTap: () => Get.back(),
                            child: Image.asset(
                              AppImages.closeIcon,
                              height: height * 0.07,
                              width: width * 0.07,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      AppText.trendingText,
                      style: AppTextStyles.medium.copyWith(
                        fontSize: width * .05,
                        color: AppColors.blackColor,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    //trending style list
                    SizedBox(
                      height: height * 0.15,
                      child: ListView.separated(
                        separatorBuilder: (context, index) =>
                            SizedBox(width: width * 0.02),
                        itemBuilder: (context, index) {
                          final items = trendingStylesList[index];
                          return styleListTile(
                            onTap: () {},
                            height: height,
                            width: width,
                            styleImagePath: items.styleImagePath,
                            styleName: items.styleName,
                          );
                        },
                        itemCount: trendingStylesList.length,
                        scrollDirection: Axis.horizontal,
                      ),
                    ),
                    Text(
                      AppText.allStylesText,
                      style: AppTextStyles.medium.copyWith(
                        fontSize: width * .05,
                        color: AppColors.blackColor,
                      ),
                    ),
                    SizedBox(height: height * 0.01),
                    //all styles list
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final items = allStylesList[index];
                        return styleListTile(
                          onTap: () {},
                          height: height,
                          width: width,
                          styleImagePath: items.styleImagePath,
                          styleName: items.styleName,
                        );
                      },
                      itemCount: allStylesList.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        mainAxisSpacing: height * 0.01,
                        crossAxisSpacing: width * 0.02,
                        childAspectRatio: 0.7,
                      ),
                    ),
                  ],
                ).paddingSymmetric(horizontal: 20),
              ),
            ),

            customAppButton(
              height: height * 0.056,
              width: width,
              text: AppText.applyText,
              onTap: () {},
              context: context,
            ),
          ],
        ),
      ),
    );
  }
}
