import 'package:flutter/material.dart';
import 'package:imagine_me/ui/screens/Setting/setting_function.dart';
import 'package:imagine_me/utils/app_colors.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';

import '../../widgets/Gallery Widgets/custom_app_bar.dart';
import '../../widgets/Gallery Widgets/custom_app_button.dart';
import 'gallery_screen.dart';

class EmptyGalleryScreen extends StatefulWidget {
  const EmptyGalleryScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _EmptyGalleryScreenState();
  }
}

class _EmptyGalleryScreenState extends State<EmptyGalleryScreen> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: customAppBar(
          containerText: AppText.proText,
          context: context,
          onProButtonTap: () {},
          onSettingTap: () {
            openSettingBottomSheet(context: context);
          },
        ),
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          //subtitle
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.05,
                vertical: height * 0.02,
              ),
              child: Container(
                width: width,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: 0.5,
                      color: AppColors.darkGreyColor,
                    ),
                  ),
                ),
                child: Text(
                  AppText.yourGalleryText,
                  textAlign: TextAlign.start,
                  style: AppTextStyles.regular.copyWith(
                    fontSize: width * 0.05,
                    color: AppColors.darkGeryTextColor,
                  ),
                ),
              ),
            ),
            //main content
            SizedBox(height: height * 0.25),
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImages.emptyGalleryImage,
                    height: height * 0.1,
                    width: width * 0.25,
                    alignment: AlignmentGeometry.center,
                  ),
                  Text(
                    AppText.yourGalleryIsEmptyText,
                    style: TextStyle(
                      fontFamily: "Lato",
                      fontSize: width * 0.05, //Dimensions.fontSizeExtraLarge,
                      color: AppColors.greyColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  //start creating button
                  customAppButton(
                    height: height * 0.06,
                    width: width * 0.75,
                    text: AppText.startCreatingText,
                    child: Image.asset(
                      AppImages.proIcon,
                      height: height * 0.06,
                      width: width * 0.06,
                      color: AppColors.whiteColor,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => GalleryScreen(),
                        ),
                      );
                    },
                    context: context,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
