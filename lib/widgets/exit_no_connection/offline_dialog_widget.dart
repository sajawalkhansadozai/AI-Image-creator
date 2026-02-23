import 'package:flutter/material.dart';
import 'package:imagine_me/controllers/exit_no_connection/imaginemecontroller.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/widgets/exit_no_connection/gradienttext.dart';

class OfflineDailoWidget extends StatelessWidget {
  final ImagineeMeController controller;

  const OfflineDailoWidget({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        child: Center(
          child: GestureDetector(
            onTap: () {}, // Prevent closing when tapping dialog
            child: Stack(
              clipBehavior: Clip.none, // allow image outside container if needed
              children: [
                Container(
                  height: 231,
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 10),
                      Center(
                        child: Image(
                          height: 52,
                          width: 52,
                          image: AssetImage(AppImages.connection),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        AppText.offline,
                        textAlign: TextAlign.start,
                        style: AppTextStyles.medium.copyWith(
                          fontSize: 30,
                          color: const Color(0xFF2C2C2C),
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.none,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppText.pleasecheck,
                        textAlign: TextAlign.start,
                        style: AppTextStyles.regular.copyWith(
                          fontSize: 12,
                          color: const Color(0xFF888888),
                          decoration: TextDecoration.none,
                        ),
                      ),
                      const SizedBox(height: 34),
                      GradientTextWithStyle(
                        text: AppText.tryagain,
                        baseStyle: AppTextStyles.regular,
                        underlineHeight: 1,
                      ),
                    ],
                  ),
                ),

                // Top-right small image
                Positioned(
                  top: 12, 
                  right:40, 
                  child: GestureDetector(
                
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDCDCDC),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: Image.asset(
                        AppImages.cross,
                        width: 12,
                        height: 12,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
              ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
