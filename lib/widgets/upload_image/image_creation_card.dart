import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/widgets/upload_image/gradient_slider.dart';

class ImageCreationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? analyzer;
  final VoidCallback? onTap;

  const ImageCreationCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.analyzer,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: 20.0, right: 20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          padding: const EdgeInsets.only(top: 65),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.max,   // <-- FIX
              children: [
                Image(image: AssetImage(AppImages.animationimage)),
                const SizedBox(height: 4),      
                 Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF888888),
                  ),
                ),
                SizedBox(height: 4,),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF888888),
                  ),
                ),
                 const SizedBox(height: 32),
             GradientSlider(),
                const SizedBox(height: 12),

                Expanded(
                  child: analyzer ?? Container(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
