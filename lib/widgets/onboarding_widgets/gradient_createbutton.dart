import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';

class GradientCreateButton extends StatelessWidget {
  const GradientCreateButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  static const Color startColor = Color(0xFF7D2DFE); // #7D2DFE
  static const Color endColor = Color(0xFFFF7EB3); // #FF7EB3

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40.0), 
        gradient: const LinearGradient(
          colors: [startColor, endColor],
          begin: Alignment.topCenter,
          end: Alignment.centerRight,
        ),
        
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          // Set the background color to transparent so the gradient shows through
          backgroundColor: Colors.transparent,
          elevation: 0, 
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40.0),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min, // Wrap content tightly
          children: [
           Image(
            image: AssetImage(           
            AppImages.createbuttonicon)),
            const SizedBox(width: 4), // Spacing between icon and text
            Text(
              AppText.create,
              style:AppTextStyles.bold.copyWith(
                color: Colors.white,
              fontSize: 16
              ),
            ),
          ],
        ),
      ),
    );
  }
}