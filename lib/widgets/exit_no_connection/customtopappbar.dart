import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/ui/screens/Setting/setting_function.dart';
import 'package:imagine_me/utils/app_images.dart';

class CustomTopAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onBackTap;
  final String rightText;
  // final IconData? rightIcon;

  const CustomTopAppBar({
    super.key,
    required this.onBackTap,
    required this.rightText,
    // required this.rightIcon,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFFFFFFFF),
      automaticallyImplyLeading: false,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: GestureDetector(
            onTap: () {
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
                  height: 15,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
      ],
      elevation: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: (){
              Get.back();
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
                  AppImages.backArrow,
                  width: 15,
                  height: 15,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
    
          const SizedBox(width: 30),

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
                  height: 20,
                  width: 20,
                ),
                const SizedBox(width: 4),
               Text(
  rightText,
  style: const TextStyle(
    color: Color(0xFF7D2DFE),
    fontSize: 16,
    fontWeight: FontWeight.w800,
    fontStyle: FontStyle.italic, // ← Make text italic
  ),
),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // FIXED: Removed the extra height
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
