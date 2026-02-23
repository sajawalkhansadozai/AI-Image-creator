import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:imagine_me/controllers/splash/splash_contorller.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/widgets/upload_image/gradient_slider.dart';

class SplashScreen extends StatelessWidget {
  SplashScreen({super.key});

  final SplashController controller = Get.put(SplashController());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(height: height * 0.12),

              Column(
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                      image: DecorationImage(
                        image: AssetImage(AppImages.newlogo),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    AppText.imaginMeText,
                    style: AppTextStyles.bold.copyWith(
                      fontSize: 20,
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: Column(
                  children: [
                    GradientSlider(),
                    const SizedBox(height: 12),
                    Text(
                      AppText.gettingtext,
                      style: AppTextStyles.regular.copyWith(
                        fontSize: 12,
                        color: Color(0xFF888888),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
