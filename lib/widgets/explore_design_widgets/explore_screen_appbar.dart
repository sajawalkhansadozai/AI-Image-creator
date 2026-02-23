import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/ui/screens/Setting/setting_function.dart';
import 'package:imagine_me/ui/widgets/Settings/custom_setting_bottom_sheet.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';

class ExploreScreenAppbar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onBackTap;
  final String rightText;

  const ExploreScreenAppbar({
    super.key,
    required this.onBackTap,
    required this.rightText,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      automaticallyImplyLeading: false,
      elevation: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // LEFT: App logo + "Imagine Me" text
          Row(
            children: [
              Image.asset(
                AppImages.applogo,
                width: 32,
                height: 32,
              ),
              const SizedBox(width: 4),
              Text(
                AppText.appTitle,
                style: AppTextStyles.medium.copyWith(
                  fontSize: 26,
                ),
              ),
            ],
          ),

          // CENTER: empty space
          const SizedBox.shrink(),

          // RIGHT: Sparkle box + Setting icon
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Color(0xFFB699FF).withOpacity(0.35),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Image.asset(
                      AppImages.sparkle,
                      height: 15,
                      width: 15,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      rightText,
                      style: const TextStyle(
                        color: Color(0xFF7D2DFE),
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap:(){
                   openSettingBottomSheet(context: context);
                },
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDCDCDC),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Image.asset(
                      AppImages.setting,
                      width: 15,
                      height: 14,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
