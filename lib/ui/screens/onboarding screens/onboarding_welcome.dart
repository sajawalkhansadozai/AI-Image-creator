import 'package:flutter/material.dart';
import 'package:get/get.dart';
// Assuming your paths are correct, keep the original imports
import 'package:imagine_me/controllers/onboarding_controller/onboarding_controller.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_routes.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/widgets/onboarding_widgets/customprimary_button.dart';

class OnboardingWelcomeScreen extends StatelessWidget {
  // It's generally better practice to make the controller final and private
  final OnboardingController controller = Get.put(OnboardingController());

  OnboardingWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    
    const double whiteContainerHeightRatio = 0.45; 

    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          SizedBox(
            height: screenHeight, 
            child: Padding(
              padding: const EdgeInsets.only(bottom: 230.0),
              child: Image.asset(
                AppImages.welcomescreen, // Use your image asset path
                fit: BoxFit.cover, // Cover the entire space
              ),
            ),
          ),
         
          // White Fade Container at Bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: screenHeight * whiteContainerHeightRatio,
            child: Container(
              
                decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    // Start fading from transparent to white higher up
                    Color(0x00FFFFFF), // Transparent (A=0x00)
                    Color(0xFFFFFFFF), // Fully White (A=0xFF)
                    Color(0xFFFFFFFF), // Fully White
                  ],
                  stops: [0.0, 0.4, 1.0], // Adjust stops to control where the solid white begins
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0 ),
                child: Column(
                  // Align content to the start (top) of the white container area
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: screenHeight * 0.6 - 334), 

                    const Text(
                      AppText.hey,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2C2C2C),
                      ),
                    ),
                    const SizedBox(height: 6),
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        children: [
                            TextSpan(
                            text: AppText.wel, // "Welcome to "
                            style: AppTextStyles.bold.copyWith(
                              fontSize: 22,
                              color: const Color(0xFF2C2C2C),
                            ),
                          ),
                          // ... inside RichText ...
TextSpan(
  text: AppText.imaginMeText, // "Imagine Me"
  style: TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    foreground: Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF8A45FF), // Purple
          Color(0xFFFF7EB3), // Pink
        ],
      ).createShader(
        // INCREASE THIS WIDTH (e.g., from 200 to 400)
        Rect.fromLTWH(0, 0, 400, 50), 
      ),
  ),
),
// ...
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      AppText.seeyourself, // "See yourself in ways you've never imagined."
                      style: AppTextStyles.regular.copyWith(
                          fontSize: 12, color: const Color(0xFF2C2C2C)),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20), 
                    CustomPrimaryButton(
                      text: AppText.lets, // "Lets Begin"
                      imagePath: AppImages.arrowforward,
                      onPressed: () {
                        // Navigate to the next screen using GetX
                       Get.toNamed(AppRoutes.onboardingscreen1);

                      },
                    ),
                  ],
                ),
              ),
            ),
          ),   
        
        ],
      ),
    );
  }
}