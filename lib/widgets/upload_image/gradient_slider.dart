import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/chatinput_contoller/clarityslidercontroller.dart';

class GradientSlider extends StatelessWidget {
  final SliderController controller = Get.put(SliderController());

   GradientSlider({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return GestureDetector(
        onHorizontalDragUpdate: (details) {
          RenderBox box = context.findRenderObject() as RenderBox;
          double localDx = box.globalToLocal(details.globalPosition).dx;
          double width = box.size.width;

          double newValue = (localDx / width).clamp(0.0, 1.0);
          controller.progress.value = newValue;
        },
        child: Container(
          width: 250,
          height: 6,
          decoration: BoxDecoration(
            color: Color(0xFFEFEFEF),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
           color: Color(0xFFBDBDBD), // Set your border color here
           width: 0.5, // Set border width
),
          ),
          child: Stack(
            children: [
              // Colored gradient progress
              FractionallySizedBox(
                widthFactor: controller.progress.value,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF8A45FF),
                        Color(0xFFFF7EB3),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
