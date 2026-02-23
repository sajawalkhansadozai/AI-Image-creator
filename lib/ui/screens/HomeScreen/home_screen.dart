import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:imagine_me/ui/screens/HomeScreen/styles_bottom_sheet.dart';
import 'package:imagine_me/ui/screens/Setting/setting_function.dart';
import 'package:imagine_me/ui/widgets/Home%20Widgets/home_styles_list.dart';
import 'package:imagine_me/ui/widgets/Gallery%20Widgets/custom_app_bar.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/utils/dimensions.dart';

import '../../widgets/Home Widgets/custom_textfield_container.dart';
import '../../widgets/Home Widgets/home_style_list_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: customAppBar(
          containerText: AppText.threeText,
          context: context,
          onProButtonTap: () {},
          onSettingTap: () {
            openSettingBottomSheet(context: context);
          },
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: height * 0.035),
            //background image
            Image.asset(AppImages.homeBgImage, height: height * 0.25),
            SizedBox(height: height * 0.015),
            //subtitle
            Text(
              AppText.homeSubtitleText,
              textAlign: TextAlign.center,
              maxLines: 2,
              softWrap: true,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.regular.copyWith(
                fontSize: Dimensions.fontSizeDefault,
                color: AppColors.darkGreyColor,
              ),
            ).paddingSymmetric(horizontal: width * 0.1),
            SizedBox(height: height * 0.015),
            //style
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppText.stylesText,
                  style: AppTextStyles.medium.copyWith(
                    fontSize: Dimensions.fontSizeExtraLarge,
                    color: AppColors.blackColor,
                  ),
                ),
                //see all >> open bottom navigation to choose style
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      useSafeArea: true,
                      isScrollControlled: true,
                      context: context,
                      builder: (context) => SeeAllStylesBottomSheet(),
                    );
                  },
                  child: Text(
                    AppText.seeAllText,
                    style: AppTextStyles.medium.copyWith(
                      fontSize: Dimensions.fontSizeDefault,
                      color: AppColors.darkGeryTextColor,
                    ),
                  ),
                ),
              ],
            ),
            //trending styles list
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
            //edit text container
            customTextFieldContainer(
              height: height,
              width: width,
              context: context,
            ),
          ],
        ).paddingSymmetric(horizontal: 20),
      ),
      bottomNavigationBar: BottomAppBar(child: Text("bottom bar")),
    );
  }
}
